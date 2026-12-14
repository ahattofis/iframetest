# ######## PX FILE DOWNLOAD OPTIONS
options_api <- list(
  en=list(
    subtheme = "Health",
    db = "https://cystatdb.cystat.gov.cy:443/api/v1/en/8.CYSTAT-DB/",
    pxf = "Health/Summary Tables/2100011E.px",
    user_link ="https://cystatdb.cystat.gov.cy:443/sq/0a798355-8c30-4c8e-ba37-e25a094e4029"
  ),
  el=list(
    subtheme = "Health",
    db = "https://cystatdb.cystat.gov.cy:443/api/v1/el/8.CYSTAT-DB/",
    pxf = "Health/Summary Tables/2100011G.px",
    user_link ="https://cystatdb.cystat.gov.cy:443/sq/620cb6c9-b325-48a1-ab46-f3014b97713c"
  )
)

# ######## PX FILE EDIT OPTIONS
options_pxf <- list(
  en=list(
    col_value   = "Health Indicators, Annual",
    col_date    = "YEAR",
    col_trnsp = list("INDICATOR"),
    col_trnsp_colnames = list(c("Persons per doctor", "Persons per nurse (incl. midwives)", "Persons per hospital bed")),    
    col_trnsp_renamefrom = NULL,
    col_trnsp_renameto = NULL,
    col_filter_str = ""
  ),
  el=list(
    col_value   = "Δείκτες Υγείας, Ετήσια",
    col_date    = "ΕΤΟΣ",
    col_trnsp = list("ΔΕΙΚΤΗΣ"),
    col_trnsp_colnames = list(c("Άτομα ανά ιατρό", "Άτομα ανά νοσηλευτή (συμπ. μαίες)", "Άτομα ανά νοσοκομειακή κλίνη")),    
    col_trnsp_renamefrom = NULL,
    col_trnsp_renameto = NULL,
    col_filter_str = ""
  )
)

# ######## FIGURE OPTIONS
options_fig <- list(
  title = list(
    en = "Health Care Indicators",
    el = "Δείκτες Ιατρικής Περίθαλψης"
  ),
  gen=list(
    margin_b = list(l = 100, r = 100, b = 50, t = 50), # figure margin from border
    standoff = 10,           # distance axes labels from axes
    chart_type = "bar",     # "bar" or "line"
    bar_mode = "group"      #  in case chart_type = "bar": stack or group
  ),
  fonts = list(
    font_t = "Verdana",     # font type
    font_c = "black",       # font color
    font_s = 13,            # font size for axes/ticks/labels
    title_s = 15            # font size for title
  ),
  hover = list(
    hover_t = "x unified",  # hover type # Set to "x" to have separate tooltips for each graph line/bar shown
    hover_c = "black",  # hover font color
    hover_b = "black",  # hover border color
    hover_bg = "white",     # hover background color # Set to NULL to have separate background colors for each graph line/bar shown (if hover_t = "x")
    hover_xf = list(
      en="Year: %Y",
      el="Έτος: %Y"
    )      # hover format of x-axis data
  ),
  spikeline = list(
    spike_t = 'dash',      # spikeline type e.g. 'solid' OR 'dash'
    spike_c = "black",  # spikeline color
    spike_s = 2             # spikeline size
  ),
  showlegend = TRUE,
  legend = list(
    x = 0.5,
    y = -0.05,
    xanchor = "center",
    yanchor = "top",
    orientation = "h",
    itemwidth = 50
  ),
  show_updmenu = FALSE,
  updmenus = list(
    updm_t = "buttons",     #"buttons" --> radio buttons, "dropdown" --> dropdown list
    updm_x = 0.05          # position of menus along x-axis
  ),
  xaxis = list(
    xaxis_h = "",      # x-axis header
    xaxis_la = 0,         # x-axis angle of labels
    xaxis_rs_v = FALSE,      # should a rangslider appear on the x-axis?
    tickformat = "%Y",
    xaxis_rs_t = "date",    # type of rangeslider
    xaxis_rs_c = "white",   # background color of rangeslider
    xaxis_rs_s = 0.03       # thicness of rangeslider
  ),
  yaxis = list(
    en = list(title = "Persons ", 
              tickformat = ",.0f",
              tickmode = "linear",
              tick0 = 0,
              dtick = 250,
              ticks = "outside",
              ticklen = 8,
              tickcolor = "transparent"),
    el = list(title = "Άτομα ", 
              tickformat = ",.0f",
              tickmode = "linear",
              tick0 = 0,
              dtick = 250,
              ticks = "outside",
              ticklen = 8,
              tickcolor = "transparent")
  ),
  use_annotations = TRUE,
  annotations = list( # for y-axis label to appear at the top, where the axis arrow ends
    x = 0.01,
    y = 1.01,
    xref = "paper",
    yref = "paper",
    showarrow = FALSE,
    xanchor = "right",
    yanchor = "middle"
  ),
  trace = list(
    list(
      en=list(
        yaxis_h = "Persons per Doctor",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "Persons per Doctor",   # hover header (y-axis)
        name = "Persons per Doctor"
      ),
      el=list(
        yaxis_h = "Άτομα ανά Ιατρό",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "Άτομα ανά Ιατρό",   # hover header (y-axis)
        name = "Άτομα ανά Ιατρό"
      ),
      hover_f = "{y:.0f}",    # y-values display format
      type = 'bar',       # line graph, bar chart, etc...

      # --- BAR GRAPH options - in case of a bar chart
      bar_c = '#31576F' # bar color
    )
    ,
    list(
      en=list(
        yaxis_h = "Persons per Nurse",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "Persons per Nurse",   # hover header (y-axis)
        name = "Persons per Nurse"
      ),
      el=list(
        yaxis_h = "Άτομα ανά Νοσηλευτή",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "Άτομα ανά Νοσηλευτή",   # hover header (y-axis)
        name = "Άτομα ανά Νοσηλευτή"
      ),
      hover_f = "{y:.0f}",    # y-values display format
      type = 'bar',       # line graph, bar chart, etc...

      # --- BAR GRAPH options
      bar_c = '#4FA3C1' # bar color
    )
    ,
    list(
      en=list(
        yaxis_h = "Persons per Hospital Bed",  # y-axis header
        buttn_h = "",    # button header
        hover_h = "Persons per Hospital Bed",   # hover header (y-axis)
        name = "Persons per Hospital Bed"
      ),
      el=list(
        yaxis_h = "Άτομα ανά Νοσοκομειακή Κλίνη",  # y-axis header
        buttn_h = "",   # button header
        hover_h = "Άτομα ανά Νοσοκομειακή Κλίνη",   # hover header (y-axis)
        name = "Άτομα ανά Νοσοκομειακή Κλίνη"
      ),
      hover_f = "{y:.0f}",    # y-values display format
      type = 'bar',       # line graph, bar chart, etc...

      # --- BAR GRAPH options
      bar_c = '#FFAD2D' # bar color
    )
  ),
  onRender = list(
    ADD_BORDER = list(TRUE, "1px solid black"), # border style
    ADD_INSET = list(TRUE, "10px 100px 10px 100px") # border style
    # ,
    # ADD_MARGIN = list(TRUE, c('10px','100px','10px','100px')) # margins clockside from top - unused, replaced by inset=20px in prependContent function
  )
)



