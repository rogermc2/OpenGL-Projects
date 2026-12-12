#version 410 core

uniform sampler2D sampler;
in vec2 TexCoord;
out vec4 colour;

void main()
{
	colour = texture (sampler, TexCoord);
}
