#version 410 core

out vec4 colour_out;

void main()
{
	colour_out = vec4 (sin (gl_FragCoord.x),
	cos (gl_FragCoord.y), cos (gl_FragCoord.z), 1.0);
}
