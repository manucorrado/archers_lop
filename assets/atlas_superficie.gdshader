shader_type canvas_item;
render_mode unshaded;

uniform bool walnut = true;
uniform vec4 ground : source_color;
uniform vec2 dimensions;
uniform sampler2D bow : source_color, filter_linear_mipmap, repeat_disable;
uniform vec4 bow_rect;
uniform float ink = 0.0;

void fragment() {
	vec2 p = UV * dimensions;
	vec3 color = ground.rgb;
	if (walnut) {
		float bend = 3.8 * sin(p.x * .008 + p.y * .023) + 1.7 * sin(p.x * .017 + p.y * .041);
		float fibre = sin((p.y + bend) * 1.9) * sin((p.y + bend * .7) * .63);
		float rings = sin((p.y + bend * 2.0) * .12 + sin(p.y * .03));
		float light = .92 + .16 * (1.0 - smoothstep(.08, .75, distance(UV, vec2(.54, .46))));
		color *= light + fibre * .035 - pow(max(rings, 0.), 14.) * .055;
	} else {
		vec2 thread = vec2(p.x + p.y * .13, p.y - p.x * .13);
		vec2 weave = cos(thread * 1.33);
		color *= .994 + .010 * weave.x + .014 * weave.y + .005 * weave.x * weave.y;
	}
	if (ink > 0.) {
		vec2 art_uv = (p - bow_rect.xy) / bow_rect.zw;
		vec4 art = texture(bow, art_uv);
		if (walnut) {
			// Turn dark contour lines into brass and let the grain show through the fills.
			float fill = smoothstep(.16, .86, art.g);
			art.rgb = mix(vec3(.99, .85, .62), color + vec3(.24, .16, .09), fill);
		}
		color = mix(color, art.rgb, art.a * ink);
	}
	COLOR = vec4(color, 1.);
}
