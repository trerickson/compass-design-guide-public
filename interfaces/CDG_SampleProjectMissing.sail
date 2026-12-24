/* What a person sees when a sample project does not exist or may not be seen. One text for both cases, because telling
them apart would show that the record exists. Always with a way back. No inputs. */
a!headerContentLayout(
  backgroundColor: cons!CDG_TXT_COLOR_PAGE_CANVAS,
  contents: a!cardLayout(
    padding: "STANDARD",
    contents: rule!CDG_EmptyState(
      icon: "ban",
      title: "You can't open this project.",
      message: "It may not exist, or you may not have access to it.",
      links: a!richTextItem(
        text: "Back to Projects",
        link: a!safeLink(
          label: "Back to Projects",
          uri: a!urlForSite(sitePage: 'site!{a0c46ebf-36bb-40a1-9c11-32fc50dcc6f5}CDG Design Guide.pages.{3159979f-f5eb-44be-9501-a1fba0c8a543}list-page'),
          openLinkIn: "SAME_TAB"
        ),
        linkStyle: "STANDALONE"
      )
    )
  )
)
