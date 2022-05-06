##
## EPITECH PROJECT, 2022
## Epitech [WSL: Ubuntu]
## File description:
## Makefile
##

SRC	=	src/main.c

OBJ = $(SRC:.c=.o)

CFLAGS += -Werror -Wextra -I./include -g

NAME = ftrace

$(NAME):	$(OBJ)
		gcc -o $(NAME) $(SRC) $(CFLAGS)

all:	$(NAME)

clean:
	rm -f $(OBJ)

fclean: clean
	rm -f $(NAME)

re:	fclean all

.PHONY: all clean fclean re