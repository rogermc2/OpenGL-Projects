#version 410 core

layout (location = 0) in vec3 colour_in
// Output data
out vec4 colour_out;

void main()
{
	colour_out = vec4 (colour_in, 1.0);
}
