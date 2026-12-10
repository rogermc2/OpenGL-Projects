#version 410 core

in vec4 VS_Colour;
out vec4 Frag_Colour;

void main()
{
	Frag_Colour = VS_Colour;
}
