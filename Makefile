# ======= Colors =======

GREEN = \033[32m
YELLOW = \033[33m
BLUE = \033[34m
RED = \033[31m
RESET = \033[0m

# ======= Config =======

NAME = minishell
CFLAGS = #-Wall -Wextra -Werror #-fsanitize=address -g3
LDLIBS = -lreadline
CC = cc
INC = -I include/.

# ======= Vars =======

obj_dir = build/
src = src/signal/signal.c \
src/main.c \
src/execute/simple_command.c \
src/execute/simple_command_1.c \
src/expansions/expansions.c \
src/expansions/hdoc_utils.c \
src/expansions/quotes_utils.c \
src/expansions/expansion_utils.c \
src/tokenizer/tokenizer.c \
src/tokenizer/tokenize_core.c \
src/tokenizer/save_utils.c \
src/tokenizer/process_input.c \
src/tokenizer/token_utils.c \
src/tokenizer/merge_core.c \
src/tokenizer/resize_tokens.c \
src/redirections/redir_utils.c \
src/redirections/redirections.c \
src/main_exec.c \
src/commands/traductor.c \
src/commands/unset.c \
src/commands/export_1.c \
src/commands/pwd.c \
src/commands/echo.c \
src/commands/env.c \
src/commands/exit.c \
src/commands/export.c \
src/commands/traductor_1.c \
src/commands/cd.c \
src/pipe/pipe_1.c \
src/pipe/pipe.c \
src/parse/parse.c \
src/utils/ft_strings_2.c \
src/utils/ft_strings_3.c \
src/utils/ft_strings_1.c \
src/utils/ft_memmove.c \
src/utils/ft_atoi.c \
src/utils/lens.c \
src/utils/ft_split_custom.c \
src/utils/utils_matriz.c \
src/utils/env_utils.c \
src/utils/error.c \
src/utils/utils_vec.c \
src/utils/ft_itoa.c \
src/utils/ft_split.c \
src/utils/main_utils.c \
src/utils/valid_env.c \
src/utils/char_utils.c \

obj = $(patsubst src/%.c, $(obj_dir)%.o, $(src))

# ======= Rules =======

all: $(NAME)

$(NAME): $(obj)
	@echo "$(YELLOW)Compiling $(NAME)...$(RESET)"
	@$(CC) $(CFLAGS) -o $@ $^ $(LDLIBS)
	@echo "$(GREEN)"
	@echo "███╗   ███╗██╗███╗   ██╗██╗███████╗██╗  ██╗███████╗██╗     ██╗        "
	@echo "████╗ ████║██║████╗  ██║██║██╔════╝██║  ██║██╔════╝██║     ██║        "
	@echo "██╔████╔██║██║██╔██╗ ██║██║███████╗███████║█████╗  ██║     ██║        "
	@echo "██║╚██╔╝██║██║██║╚██╗██║██║╚════██║██╔══██║██╔══╝  ██║     ██║        "
	@echo "██║ ╚═╝ ██║██║██║ ╚████║██║███████║██║  ██║███████╗███████╗███████╗   "
	@echo "╚═╝     ╚═╝╚═╝╚═╝  ╚═══╝╚═╝╚══════╝╚═╝  ╚═╝╚══════╝╚══════╝╚══════╝   "
	@echo "By Itxine & Andrea"
	@echo "$(RESET)"

$(obj_dir)%.o: src/%.c
	@mkdir -p $(dir $@)
	@echo "$(BLUE)Compiling $<...$(RESET)"
	@$(CC) $(CFLAGS) $(INC) -c $< -o $@

clean:
	@echo "$(RED)Cleaning objects...$(RESET)"
	@rm -rf $(obj_dir)

fclean: clean
	@echo "$(RED)Cleaning $(NAME)...$(RESET)"
	@rm -f $(NAME) *.txt

re: fclean all

fsa: CFLAGS += -fsanitize=address
fsa: re

.PHONY: all clean fclean re fsa
