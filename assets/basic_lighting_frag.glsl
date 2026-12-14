#pragma language glsl3
varying vec3 normal;
varying vec4 frag_position;
uniform vec3 view_position;

uniform mat4 m_inv_view;

uniform vec4 baseColor;

vec4 effect(vec4 color, Image t, vec2 texture_coords, vec2 screen_coords) {
	vec3 normal = normalize(normal);
	vec3 frag_p = (m_inv_view * frag_position).xyz;
	vec3 view_direction = normalize(view_position - frag_p.xyz);

	vec3 sun_direction = normalize(vec3(1.0, 1.0, 1.0));
	
	float diff = dot(normal, sun_direction);
	
	vec3 reflect_direction = reflect(-sun_direction, normal);
	float spec = pow(max(dot(view_direction, reflect_direction), 0.0),3.0);
	
	vec3 result = vec3(0.92) + diff * vec3(0.03) + spec * vec3(0.2);

	vec4 texcolor = Texel(t, texture_coords);
	if( texcolor.a <= 0.0 ) discard;
	return texcolor * color * vec4(result, 1.0) * baseColor;
}
