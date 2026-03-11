@echo off
REM multiline comment
REM This tool is from https://antumdeluge.github.io/bin2header/
goto :comment
SYNOPSIS
bin2header [options] file
OPTIONS
-h, --help
Print help information & exit.

-v, --version
Print version information & exit.

-o, --output
Output file name.

-n, --hname
Header name. Default is file name with "." replaced by "_".

-s, --chunksize
Read buffer chunk size (in bytes).
Default: 1048576 (1 megabyte)

-d, --nbdata
Number of bytes to write per line.
Default: 12

-c, --datacontent
Show data content as comment.

-f, --offset
Position offset to begin reading file (in bytes).
Default: 0

-l, --length
Number of bytes to process (0 = all).
Default: 0

-p, --pack
Stored data type bit length (8/16/32).
Default: 8

-e, --swap
Set endianess to big endian for 16 & 32 bit data types.

--stdvector
Additionally store data in std::vector for C++.

--eol
Set end of line character (cr/lf/crlf).
Default: lf
:comment

REM 自动的将首个.bin文件执行转换，这样这份批处理文件更加通用。
REM 在批处理中，%%i 是一个用于循环遍历的变量。在这个例子中，%%i 用于表示 for 循环中正在处理的当前文件的路径。
REM 在批处理中，由于 % 符号有特殊的意义，因此在使用变量时需要将两个 % 符号连续使用（例如 %%i）。这样可以确保批处理正确地解析和使用变量。
REM 在每次循环中，%%i 会依次被赋值为 App_bin_to_header\*.bin 中的每个文件的路径。通过使用 %%i，我们可以在循环体内使用和处理当前文件的路径，例如执行相应的命令或操作。
for %%i in (..\App_bin_to_header\*.bin) do (
  bin2header.exe -o fw.h -n firmware.h -d 16 -eol crlf "..\App_bin_to_header\%%i"
  goto endloop
)
:endloop

REM 下面的方法中，必须指定固定的文件名，用也是可以用的。
REM This tool output file name in Win10 is "L".The -o and -n option take not effect.
REM bin2header.exe -o fw.h -n firmware.h -d 16 -eol crlf ..\App_bin_to_header\simple.bin

REM Rename the default file "L" to customized name
mv L app_fw_bin.h

REM Move the .h file to target project
REM cp app_fw_bin.h ..\app_fw_bin.h

REM modify the output file name accoreding to input parameter.It represents the version number.
set newVersion=%1
set fileName=app_fw_bin.h
REM %fileName:~0,-2% 表示从 fileName 变量的第 0 个字符开始，截取到倒数第二个字符为止的子字符串。
REM 具体来说，~ 符号表示对变量进行修饰，0 表示子字符串的起始位置（从第一个字符开始），-2 表示子字符串的结束位置（倒数第二个字符）。
REM 因此，%fileName:~0,-2% 就是去掉文件名后缀 .h 的文件名部分。
REM 最后输出的文件名如 app_fw_bin_v1.h
set newFileName=%fileName:~0,-2%_%newVersion%%fileName:~-2%
cp ..\App_bin_to_header\app_fw_bin.h ..\%newFileName%

echo batch file conv_bin_to_h_file.bat output : %newFileName% updated