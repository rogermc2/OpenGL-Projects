#include <windows.h>
#include "Model.h"
#include "Sprite.h"
#include "Input.h"
#include "glut.h"

HINSTANCE hInstance = NULL;
HDC hDC = NULL;
HGLRC hRC = NULL;
HWND hWnd = NULL;
bool fullscreen = false;
float fRotate = 1.0f;

Model* ship;
std::vector<Model*> asteroids;

Input* m_input;



LRESULT CALLBACK WndProc(HWND, UINT, WPARAM, LPARAM);

void ReSizeGLScene(const GLsizei p_width, const GLsizei p_height)
{
	GLsizei h = p_height;
	GLsizei w = p_width;
	if (h == 0)
	{
		h = 1;
	}
	glViewport(0, 0, w, h);
	glMatrixMode(GL_PROJECTION);
	glLoadIdentity();
	gluPerspective(45.0f, (GLfloat)w / (GLfloat)h, 0.1f, 100.0f);
	glMatrixMode(GL_MODELVIEW);
	glLoadIdentity();
}

const bool InitGL()
{
	glShadeModel(GL_SMOOTH);
	glClearColor(0.0f, 0.0f, 0.0f, 0.0f);
	glClearDepth(1.0f);
	glEnable(GL_DEPTH_TEST);
	glDepthFunc(GL_LEQUAL);
	glHint(GL_PERSPECTIVE_CORRECTION_HINT, GL_NICEST);
	return true;
}

GLvoid KillGLWindow(GLvoid)
{
	if (fullscreen)
	{
		ChangeDisplaySettings(NULL, 0);
		ShowCursor(TRUE);
	}
	if (hRC)
	{
		wglMakeCurrent(NULL, NULL);
		wglDeleteContext(hRC);
		hRC = NULL;
	}
	if (hDC)
	{
		ReleaseDC(hWnd, hDC);
		hDC = NULL;
	}
	if (hWnd)
	{
		DestroyWindow(hWnd);
		hWnd = NULL;
	}
	UnregisterClass("OpenGL", hInstance);
	hInstance = NULL;
}

const bool CreateGLWindow(const char* p_title, const int p_width, const int p_height, const int p_bits, const bool p_fullscreenflag)
{
	GLuint PixelFormat;
	WNDCLASS wc;
	DWORD dwExStyle;
	DWORD dwStyle;
	RECT WindowRect;
	WindowRect.left = (long)0;
	WindowRect.right = (long)p_width;
	WindowRect.top = (long)0;
	WindowRect.bottom = (long)p_height;
	fullscreen = p_fullscreenflag;
	GLfloat screen_height = (GLfloat)p_height;
	GLfloat screen_width = (GLfloat)p_width;
	hInstance = GetModuleHandle(NULL);
	wc.style = CS_HREDRAW | CS_VREDRAW | CS_OWNDC;
	wc.lpfnWndProc = (WNDPROC)WndProc;
	wc.cbClsExtra = 0;
	wc.cbWndExtra = 0;
	wc.hInstance = hInstance;
	wc.hIcon = LoadIcon(NULL, IDI_WINLOGO);
	wc.hCursor = LoadCursor(NULL, IDC_ARROW);
	wc.hbrBackground = NULL;
	wc.lpszMenuName = NULL;
	wc.lpszClassName = "OpenGL";
	RegisterClass(&wc);
	if (fullscreen)
	{
		DEVMODE dmScreenSettings;
		memset(&dmScreenSettings, 0, sizeof(dmScreenSettings));
		dmScreenSettings.dmSize = sizeof(dmScreenSettings);
		dmScreenSettings.dmPelsWidth = p_width;
		dmScreenSettings.dmPelsHeight = p_height;
		dmScreenSettings.dmBitsPerPel = p_bits;
		dmScreenSettings.dmFields = DM_BITSPERPEL | DM_PELSWIDTH | DM_PELSHEIGHT;
		ChangeDisplaySettings(&dmScreenSettings, CDS_FULLSCREEN);
	}
	if (fullscreen)
	{
		dwExStyle = WS_EX_APPWINDOW;
		dwStyle = WS_POPUP;
		ShowCursor(false);
	}
	else
	{
		dwExStyle = WS_EX_APPWINDOW | WS_EX_WINDOWEDGE;
		dwStyle = WS_OVERLAPPEDWINDOW;
	}
	AdjustWindowRectEx(&WindowRect, dwStyle, FALSE, dwExStyle);
	hWnd = CreateWindowEx(dwExStyle, "OpenGL", p_title,
		dwStyle | WS_CLIPSIBLINGS | WS_CLIPCHILDREN,
		0, 0, WindowRect.right - WindowRect.left, WindowRect.bottom -
		WindowRect.top,
		NULL, NULL, hInstance, NULL);
	static PIXELFORMATDESCRIPTOR pfd =
	{
		sizeof(PIXELFORMATDESCRIPTOR),
		1,
		PFD_DRAW_TO_WINDOW | PFD_SUPPORT_OPENGL | PFD_DOUBLEBUFFER,
		PFD_TYPE_RGBA, p_bits,
		0, 0, 0, 0, 0, 0,
		0, 0, 0, 0, 0, 0, 0,
		16, 0, 0,
		PFD_MAIN_PLANE,
		0, 0, 0, 0
	};
	hDC = GetDC(hWnd);
	PixelFormat = ChoosePixelFormat(hDC, &pfd);
	SetPixelFormat(hDC, PixelFormat, &pfd);
	hRC = wglCreateContext(hDC);
	wglMakeCurrent(hDC, hRC);
	ShowWindow(hWnd, SW_SHOW);
	SetForegroundWindow(hWnd);
	SetFocus(hWnd);
	ReSizeGLScene(p_width, p_height);
	InitGL();
	return true;
}

void CheckCollisions()
{
	bool collision = false;
	for (int i = 0; i < asteroids.size(); i++)
	{
		Model* item = asteroids[i];
		collision = ship->CollidedWith(item);
		if (collision)
		{
			item->IsCollideable(false);
			item->IsVisible(false);
		}
	}
}


void ProcessInput(const float p_deltaTime)
{
	Vec3 rotation;
	m_input->Update(p_deltaTime);
	Input::Command command = m_input->GetCommand();
	switch (command)
	{
	case Input::CM_STOP:
	{
		if (ship->GetVelocity() > 0.0f)
		{
			ship->SetVelocity(0.0f);
		}
		else
		{
			ship->SetVelocity(1.0f);
		}
	}
	break;
	case Input::CM_DOWN:
	{
		rotation = ship->GetHeadingRotation();
		rotation.x += -1.0f;
		if (rotation.x < 0.0f)
		{
			rotation.x = 359.0f;
		}
		if (rotation.x < 359.0f && rotation.x > 180.0f)
		{
			if (rotation.x < 315.0f)
			{
				rotation.x = 315.0f;
			}
		}
		ship->SetHeadingRotation(rotation);
	}
	break;
	case Input::CM_UP:
	{
		rotation = ship->GetHeadingRotation();
		rotation.x += 1.0f;
		if (rotation.x > 359.0f)
		{
			rotation.x = 0.0f;
		}
		if (rotation.x > 0.0f && rotation.x < 180.0f)
		{
			if (rotation.x > 45.0f)
			{
				rotation.x = 45.0f;
			}
		}
		ship->SetHeadingRotation(rotation);
	}
	break;
	case Input::CM_LEFT:
	{
		rotation = ship->GetHeadingRotation();
		rotation.z += 1.0f;
		if (rotation.z > 359.0f)
		{
			rotation.z = 0.0f;
		}
		if (rotation.z > 0.0f && rotation.z < 180.0f)
		{
			if (rotation.z > 45.0f)
			{
				rotation.z = 45.0f;
			}
		}
		ship->SetHeadingRotation(rotation);
	}
	break;
	case Input::CM_RIGHT:
	{
		rotation = ship->GetHeadingRotation();
		rotation.z += -1.0f;
		if (rotation.z < 0.0f)
		{
			rotation.z = 359.0f;
		}
		if (rotation.z < 359.0f && rotation.z > 180.0f)
		{
			if (rotation.z < 315.0f)
			{
				rotation.z = 315.0f;
			}
		}
		ship->SetHeadingRotation(rotation);
	}
	break;
	}
}

void DrawCube()
{
	glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);
	glTranslatef(0.0f, 0.0f, -7.0f);
	glRotatef(fRotate, 1.0f, 1.0f, 1.0f);
	glBegin(GL_QUADS);
	glColor3f(0.0f, 1.0f, 0.0f);
	glVertex3f(1.0f, 1.0f, -1.0f); glVertex3f(-1.0f, 1.0f, -1.0f);
	glVertex3f(-1.0f, 1.0f, 1.0f); glVertex3f(1.0f, 1.0f, 1.0f);
	glColor3f(1.0f, 0.5f, 0.0f);
	glVertex3f(1.0f, -1.0f, 1.0f); glVertex3f(-1.0f, -1.0f, 1.0f);
	glVertex3f(-1.0f, -1.0f, -1.0f); glVertex3f(1.0f, -1.0f, -1.0f);
	glColor3f(1.0f, 0.0f, 0.0f);
	glVertex3f(1.0f, 1.0f, 1.0f); glVertex3f(-1.0f, 1.0f, 1.0f);
	glVertex3f(-1.0f, -1.0f, 1.0f); glVertex3f(1.0f, -1.0f, 1.0f);
	glColor3f(1.0f, 1.0f, 0.0f);
	glVertex3f(1.0f, -1.0f, -1.0f); glVertex3f(-1.0f, -1.0f, -1.0f);
	glVertex3f(-1.0f, 1.0f, -1.0f); glVertex3f(1.0f, 1.0f, -1.0f);
	glColor3f(0.0f, 0.0f, 1.0f);
	glVertex3f(-1.0f, 1.0f, 1.0f); glVertex3f(-1.0f, 1.0f, -1.0f);
	glVertex3f(-1.0f, -1.0f, -1.0f); glVertex3f(-1.0f, -1.0f, 1.0f);
	glColor3f(1.0f, 0.0f, 1.0f);
	glVertex3f(1.0f, 1.0f, -1.0f); glVertex3f(1.0f, 1.0f, 1.0f);
	glVertex3f(1.0f, -1.0f, 1.0f); glVertex3f(1.0f, -1.0f, -1.0f);
	glEnd();
	fRotate -= 0.05f;
}


void StartGame()
{
	m_input = new Input(hWnd);

	//Ship
	Model::Color c(0.0f, 0.0f, 1.0f);
	ship = new Model("ship.obj", c);
	Vec3 rotation(90.0f, 0.0f, 0.0f);
	ship->SetBaseRotation(rotation);
	ship->IsShip(true);
	ship->SetVelocity(1.0f);
	//Asteroid 1
	c.r = 1.0f;
	c.g = 0.0f;
	c.b = 0.0f;
	Model* asteroid = new Model("asteroid.obj", c);
	Vec3 position(0.0f, 0.0f, -10.0f);
	asteroid->SetPosition(position);
	asteroids.push_back(asteroid);
	//Asteroid 2
	c.r = 0.0f;
	c.g = 1.0f;
	c.b = 0.0f;
	asteroid = new Model("asteroid.obj", c);
	position.x = 5.0f;
	position.y = 0.0f;
	position.z = -15.0f;
	asteroid->SetPosition(position);
	asteroids.push_back(asteroid);
	//Asteroid 3
	c.r = 0.0f;
	c.g = 1.0f;
	c.b = 1.0f;
	asteroid = new Model("asteroid.obj", c);
	position.x = 5.0f;
	position.y = 5.0f;
	position.z = -20.0f;
	asteroid->SetPosition(position);
	asteroids.push_back(asteroid);
}
void Update(const float p_deltaTime)
{
	ProcessInput(p_deltaTime);
	CheckCollisions();
	ship->Update(p_deltaTime);
	for (unsigned int i = 0; i < asteroids.size(); i++)
	{
		asteroids[i]->Update(p_deltaTime);
	}
}

void Render()
{
	glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);
	glMatrixMode(GL_MODELVIEW);
	glLoadIdentity();

	for (unsigned int i = 0; i < asteroids.size(); i++)
	{
		asteroids[i]->Render();
	}
	ship->Render();
	SwapBuffers(hDC);
}

void EndGame()
{
}
void GameLoop(const float p_deltatTime)
{
	Update(p_deltatTime);
	Render();
}

int APIENTRY WinMain(_In_ HINSTANCE hInstance,
	_In_opt_ HINSTANCE hPrevInstance,
	_In_ LPTSTR lpCmdLine,
	_In_ int nCmdShow)
{
	MSG msg;
	bool done = false;
	if (!CreateGLWindow("SpaceRacer3D", 800, 600, 16, false))
	{
		return false;
	}
	StartGame();
	int previousTime = glutGet(GLUT_ELAPSED_TIME);
	while (!done)
	{
		if (PeekMessage(&msg, NULL, 0, 0, PM_REMOVE))
		{
			if (msg.message == WM_QUIT)
			{
				done = true;
			}
			else
			{
				TranslateMessage(&msg);
				DispatchMessage(&msg);
			}
		}
		else
		{
			int currentTime = glutGet(GLUT_ELAPSED_TIME);
			float deltaTime = (float)(currentTime - previousTime) / 1000;
			previousTime = currentTime;
			GameLoop(deltaTime);
		}
	}
	EndGame();
	return (int)msg.wParam;
}

LRESULT CALLBACK WndProc(HWND hWnd, UINT message, WPARAM wParam,
	LPARAM lParam)
{
	switch (message)
	{
	case WM_DESTROY:
		PostQuitMessage(0);
		break;
	case WM_SIZE:
		ReSizeGLScene(LOWORD(lParam), HIWORD(lParam));
		return 0;
	default:
		return DefWindowProc(hWnd, message, wParam, lParam);
	}
	return false;
}

