import time
import pygame


MONITOR_INDEX = 1     # 0 = primary monitor, 1 = second monitor
SCREEN_WIDTH = 1280
SCREEN_HEIGHT = 720
SQUARE_SIZE = 40      
COLUMS = 16

WHITE = (255, 255, 255)
BLACK = (0, 0, 0)


variables = {
    # Player 2:
    "arrow_up": "0",
    "arrow_down": "0",
    "arrow_left": "0",
    "arrow_right": "0",
    "rctrl": "0",
    # Player 1:
    "z": "0",
    "s": "0",
    "q": "0",
    "d": "0",
    "spacebar": "0",
}

KEY_MAP = {
    pygame.K_UP: "arrow_up",
    pygame.K_DOWN: "arrow_down",
    pygame.K_LEFT: "arrow_left",
    pygame.K_RIGHT: "arrow_right",
    pygame.K_RCTRL: "rctrl",
    pygame.K_z: "z",
    pygame.K_s: "s",
    pygame.K_q: "q",
    pygame.K_d: "d",
    pygame.K_SPACE: "spacebar",
}

def draw_variables(screen, data_dict):
    """Loops through the dictionary and draws one square per bit."""
    screen.fill(BLACK)
    square_index = 0

    for name, bits in data_dict.items():
        for bit in bits:
            column = square_index % COLUMS
            row = square_index // COLUMS

            if bit == "1":
                color = WHITE
            else:
                color = BLACK

            x = column * SQUARE_SIZE
            y = row * SQUARE_SIZE
            pygame.draw.rect(screen, color, (x, y, SQUARE_SIZE, SQUARE_SIZE))

            square_index += 1

    pygame.display.flip()

def main():
    pygame.init()
    screen = pygame.display.set_mode(
        (SCREEN_WIDTH, SCREEN_HEIGHT),
        pygame.FULLSCREEN,
        display=MONITOR_INDEX
    )
    pygame.mouse.set_visible(False)

    draw_variables(screen, variables)

    running = True
    while running:
        for event in pygame.event.get():
            if event.type == pygame.QUIT:
                running = False
            elif event.type == pygame.KEYDOWN:
                if event.key == pygame.K_ESCAPE:
                    running = False
                elif event.key in KEY_MAP:
                    variables[KEY_MAP[event.key]] = "1"
                    draw_variables(screen, variables)
            elif event.type == pygame.KEYUP:
                if event.key in KEY_MAP:
                    variables[KEY_MAP[event.key]] = "0"
                    draw_variables(screen, variables)

        time.sleep(0.02)

    pygame.quit()

if __name__ == "__main__":
    main()