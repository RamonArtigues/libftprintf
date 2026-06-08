NAME		=	libftprintf.a
CC			=	cc
CFLAGS		=	-Wall -Wextra -Werror
AR			=	ar rcs
RM			=	rm -f

HEADER		=	ft_printf.h
OBJ_DIR		=	obj

SRCS		=	ft_printf.c \
			ft_print_char.c \
			ft_print_string.c \
			ft_print_number.c \
			ft_print_unsigned.c \
			ft_print_hex.c \
			ft_print_pointer.c

OBJS		=	$(addprefix $(OBJ_DIR)/, $(SRCS:.c=.o))

all:	$(NAME)

$(NAME): $(OBJS)
	$(AR) $(NAME) $(OBJS)

$(OBJ_DIR)/%.o: %.c $(HEADER) | $(OBJ_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(OBJ_DIR):
	mkdir -p $(OBJ_DIR)

clean:
	$(RM) -r $(OBJ_DIR)

fclean: clean
	$(RM) $(NAME)

re: fclean all

.PHONY: all clean fclean re
