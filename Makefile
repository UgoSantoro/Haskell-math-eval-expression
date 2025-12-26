##
## EPITECH PROJECT, 2019
## Makefile
## File description:
## Makefile of the project
##

SRC			=	./app/Main.hs					\
				./src/EvalExpr.hs				\
				./src/ParseExpr.hs				\
				./src/Lib.hs					\

NAME		=	funEvalExpr

all			:	$(NAME)

$(NAME)		: $(SRC)
			stack build --copy-bins --local-bin-path .
			@mv $(NAME)-exe $(NAME)

stack build :

clean		:
			stack clean
			rm .stack-work funEvalExpr.cabal -rf

fclean		:	clean
			rm -f $(NAME)

re			:	fclean clean all

.PHONY		:	re fclean clean all
