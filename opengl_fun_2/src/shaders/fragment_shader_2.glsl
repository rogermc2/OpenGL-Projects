#version 410 core

in vec4 VS_Colour;
out vec4 Frag_Colour;

void main()
{
	//  Frag_Colour = vertices[1];
	Frag_Colour = VS_Colour;
	//  Frag_Colour = vec4 (gl_FragCoord.x,
	//  gl_FragCoord.y, gl_FragCoord.z, 1.0);
}
