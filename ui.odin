package zame

import "gui:skald"

State :: struct {}
Msg :: union {
	Quit_Clicked,
}

Quit_Clicked :: struct {}

th: ^skald.Theme

init :: proc() -> State {return {}}

sidebar :: proc(s: State, ctx: ^skald.Ctx(Msg)) -> skald.View {
	return skald.col(
		skald.text("Sidebar", th.color.fg, th.font.size_md),
		width = 200,
		bg = th.color.primary,
	)
}

mainview :: proc(s: State, ctx: ^skald.Ctx(Msg)) -> skald.View {
	return skald.flex(
		1,
		skald.col(skald.text("Main", th.color.fg, th.font.size_md), padding = th.spacing.md),
	)
}

view :: proc(s: State, ctx: ^skald.Ctx(Msg)) -> skald.View {
	th = ctx.theme

	menu := skald.menu_bar(
		ctx,
		[]skald.Menu_Entry(Msg) {
			{
				label = "File",
				items = []skald.Menu_Item(Msg) {
					{label = "Quit", shortcut = {.Q, {.Ctrl}}, msg = Quit_Clicked{}},
				},
			},
			{label = "View"},
			{label = "Tools"},
		},
	)

	return skald.col(
		menu,
		skald.divider(ctx, thickness = 2, color = th.color.primary),
		skald.flex(1, skald.row(sidebar(s, ctx), mainview(s, ctx), cross_align = .Stretch)),
		cross_align = .Stretch,
	)
}

update :: proc(s: State, m: Msg) -> (State, skald.Command(Msg)) {
	return s, {}
}


ui :: proc() {
	skald.run(
		skald.App(State, Msg) {
			title = "Zame",
			size = {1024, 768},
			theme = skald.theme_dark(),
			init = init,
			update = update,
			view = view,
			window_flags = {.RESIZABLE},
		},
	)
}
