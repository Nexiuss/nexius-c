
# LLDB专用调试配置
CC = clang
CFLAGS = -g -O0 -Wall -Wextra -fno-omit-frame-pointer
LDFLAGS = -lstdc++
TARGET = build/prog
SRC = main.c

# 确保输出目录存在
$(shell $(MKDIR) build)

# 生成带调试符号的可执行文件
$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $@ $^ $(LDFLAGS)

# 生成LLDB初始化命令文件
setup-lldb: $(TARGET)
	@echo "settings set target.run-args $(TARGET)" > .lldbinit
	@echo "breakpoint set --name main" >> .lldbinit
	@echo "run" >> .lldbinit

clean:
	rm -f $(TARGET) .lldbinit

.PHONY: all clean setup-lldb
