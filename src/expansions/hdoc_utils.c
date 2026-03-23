/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   hdoc_utils.c                                       :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: itlopez- <itlopez-@student.42urduliz.co>  +#+  +:+       +#+         */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2026/01/19 11:11:49 by itlopez-          #+#    #+#             */
/*   Updated: 2026/01/19 15:11:11 by itlopez-        ###   ########.fr        */
/*                                                                            */
/* ************************************************************************** */

#include <fcntl.h>
#include <stddef.h>
#include <stdio.h>
#include <sys/types.h>
#include <unistd.h>
#include "../../include/utils.h"
#include "../../include/ft_limits.h"
#include "../../include/minishell.h"

#define TMP_FILE "/tmp/tmp"

int	special_case(char *c, char **line)
{
	g_signal = 10;
	if (read(0, c, 1) <= 0)
	{
		if (g_signal != 2)
		{
			printf("warning: here-document at line 1 ");
			printf("delimited by end-of-file\n");
		}
		free(*line);
		*line = NULL;
		return (1);
	}
	if (*c == '\n')
	{
		g_signal = 0;
		return (1);
	}
	return (0);
}

static char	*hdoc_read_line(void)
{
	char	c;
	char	buf[2];
	char	*line;
	char	*tmp;

	line = ft_strdup("");
	if (!line)
		return (NULL);
	buf[1] = '\0';
	while (1)
	{
		if (special_case(&c, &line))
			break ;
		buf[0] = c;
		tmp = line;
		line = ft_strjoin(tmp, buf);
		free(tmp);
		if (!line)
			return (NULL);
	}
	return (line);
}

char	*read_input(char *delimiter)
{
	char	*str;
	char	*tmp;
	char	*buff;

	str = NULL;
	buff = NULL;
	while (!g_signal)
	{
		write(2, "> ", 2);
		str = hdoc_read_line();
		if (!str || equal(str, delimiter) || g_signal)
		{
			if (g_signal == 2)
				buff = NULL;
			free(str);
			break ;
		}
		tmp = ft_strjoin(str, "\n");
		free(str);
		str = ft_strjoin(buff, tmp);
		free_buff_tmp(buff, tmp);
		buff = str;
		free(str);
	}
	return (buff);
}

static void	write_buffer_to_fd(int fd, char *buff)
{
	if (buff && write(fd, buff, ft_strlen(buff)) == -1)
	{
		close(fd);
		free(buff);
		error_handle_f(1, "Failed to write to temporary file\n");
		return ;
	}
	free(buff);
	close(fd);
}

void	save_buffer(char *buff, int	*j)
{
	char	name[66];
	char	*file_no;
	mode_t	permitions;
	int		fd;

	if (*j > HDOC_MAX)
		error_handle_f(1, "Exceeded maximum Here-Document number\n");
	ft_memmove(name, TMP_FILE, ft_strlen(TMP_FILE) + 1);
	file_no = ft_itoa(*j);
	ft_strlcat(name, file_no, 66);
	free(file_no);
	permitions = S_IRUSR | S_IWUSR | S_IRGRP | S_IWGRP | S_IROTH;
	fd = open(name, O_WRONLY | O_CREAT | O_TRUNC, permitions);
	if (fd == -1)
	{
		free(buff);
		error_handle_f(1, "Failed to open temporary file\n");
		return ;
	}
	write_buffer_to_fd(fd, buff);
}
