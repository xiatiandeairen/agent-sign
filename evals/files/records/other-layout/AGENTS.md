# jot

命令行笔记工具：在终端里记一条、搜一条、导出全部。

只管本机上的笔记；多人协作和网页端不做。

## 在这里干活

- 改动前看 [docs/guards.md](docs/guards.md)，里面是不能破的几条。
- 换存储、换依赖之前先翻 [docs/adr/](docs/adr/)，很多做法已经讨论过。
- 动命令或导出格式之前看 [docs/compat.md](docs/compat.md)。

## 做完的标准

`make check` 通过，并且导出再导入一遍，内容一致。
