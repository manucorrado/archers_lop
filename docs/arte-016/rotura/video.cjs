// Encode the native Godot frames at their exact timestamps using Chrome WebCodecs.
// Run from the repository root with Node and Playwright installed.
const fs = require('node:fs')
const { pathToFileURL } = require('node:url')
const { chromium } = require('playwright')
const fps = 24
const hex = s => Buffer.from(s, 'hex')
function uint(n) {
  const h = n.toString(16)
  return hex(h.padStart(h.length + h.length % 2, '0'))
}
function element(id, ...fields) {
  const body = Buffer.concat(fields.map(f => Buffer.isBuffer(f) ? f : typeof f === 'number' ? uint(f) : Buffer.from(f)))
  const length = Buffer.alloc(4)
  length.writeUInt32BE(0x10000000 + body.length)
  return Buffer.concat([hex(id), length, body])
}
function webm(frames, width, height) {
  const e = element
  const head = e('1a45dfa3', e('4286',1),e('42f7',1),e('42f2',4),e('42f3',8),e('4282','webm'),e('4287',2),e('4285',2))
  const duration = Buffer.alloc(8)
  duration.writeDoubleBE(frames.length * 1000 / fps)
  const info = e('1549a966',e('2ad7b1',1000000),e('4d80','WebCodecs'),e('5741','Godot preview'),e('4489',duration))
  const tracks = e('1654ae6b',e('ae',e('d7',1),e('73c5',1),e('83',1),e('86','V_VP8'),
    e('23e383',Math.round(1e9/fps)),e('e0',e('b0',width),e('ba',height))))
  const clusters = [], cues = []
  let offset = info.length + tracks.length
  for (let i=0; i<frames.length; i+=fps) {
    const start = i*1000/fps
    if (!frames[i].key) throw Error('Missing key frame')
    const blocks = frames.slice(i,i+fps).map((f,j)=>{
      const h = Buffer.from([129,0,0,f.key?128:0])
      h.writeInt16BE(Math.round(j*1000/fps),1)
      return e('a3',h,Buffer.from(f.bytes,'base64'))
    })
    const cluster = e('1f43b675',e('e7',start),...blocks)
    cues.push(e('bb',e('b3',start),e('b7',e('f7',1),e('f1',offset))))
    clusters.push(cluster)
    offset += cluster.length
  }
  return Buffer.concat([head,e('18538067',info,tracks,...clusters,e('1c53bb6b',...cues))])
}
async function main() {
  const browser = await chromium.launch({channel:'chrome',headless:true})
  try {
    for (const id of process.argv.slice(2)) {
      if (!['r1','r2'].includes(id)) throw Error('Expected r1 or r2')
      const dir = 'build/qa/rotura016/'+id
      const page = await browser.newPage()
      await page.goto(pathToFileURL(dir+'/000.png').href)
      await page.exposeFunction('framePNG',i=>fs.readFileSync(dir+'/'+String(i).padStart(3,'0')+'.png').toString('base64'))
      const data = await page.evaluate(async fps=>{
        const frames = []
        const {naturalWidth:width,naturalHeight:height} = document.images[0]
        let failure
        const encoder = new VideoEncoder({output:c=>{
          const bytes = new Uint8Array(c.byteLength)
          c.copyTo(bytes)
          let raw = ''
          for(let i=0;i<bytes.length;i+=16000)raw+=String.fromCharCode(...bytes.subarray(i,i+16000))
          frames.push({key:c.type==='key',bytes:btoa(raw)})
        },error:e=>{failure=e}})
        encoder.configure({codec:'vp8',width,height,framerate:fps,bitrate:3400000})
        for(let i=0;i<fps*5;i++){
          const img=new Image()
          img.src='data:image/png;base64,'+await window.framePNG(i)
          await img.decode()
          const f=new VideoFrame(img,{timestamp:Math.round(i*1e6/fps)})
          encoder.encode(f,{keyFrame:i%fps===0})
          f.close()
        }
        await encoder.flush()
        if(failure)throw failure
        encoder.close()
        return {width,height,frames}
      },fps)
      if(data.frames.length!==fps*5)throw Error('Incomplete clip')
      fs.writeFileSync(__dirname+'/'+id+'/rotura.webm',webm(data.frames,data.width,data.height))
      console.log(id,data.width,data.height,data.frames.length)
      await page.close()
    }
  } finally { await browser.close() }
}
main().catch(e=>{console.error(e);process.exitCode=1})
