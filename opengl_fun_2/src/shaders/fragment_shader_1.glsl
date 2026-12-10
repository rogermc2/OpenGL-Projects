#version 410 core

out vec4 Frag_Colour;

void main()
{
	Frag_Colour = vec4 (gl_FragCoord.x, gl_FragCoord.y,
		 gl_FragCoord.z, 1.0);
}
