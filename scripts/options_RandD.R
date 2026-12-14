# ######## PX FILE DOWNLOAD OPTIONS
options_api <- list(
  en=list(
    subtheme = "RandD",
    db = "https://cystatdb.cystat.gov.cy:443/api/v1/en/8.CYSTAT-DB/",
    pxf = "Research and Development/1200010E.px",
    user_link ="https://cystatdb.cystat.gov.cy:443/sq/d11c8cc8-c66d-4bd0-acc5-174395c86fcd"
  ),
  el=list(
    subtheme = "RandD",
    db = "https://cystatdb.cystat.gov.cy:443/api/v1/el/8.CYSTAT-DB/",
    pxf = "Research and Development/1200010G.px",
    user_link ="https://cystatdb.cystat.gov.cy:443/sq/b5297a93-3bc8-405d-bff8-10f88fbcf07d"
  )
)

# ######## PX FILE EDIT OPTIONS
options_pxf <- list(
  en=list(
    col_value = "Main Indicators for Research and Development, Annual",
    col_date  = "YEAR",      
    col_trnsp = list("INDICATOR"),
    col_trnsp_colnames = list(       
      c(
        "R&D personnel, by field of science: Natural Sciences",
        "R&D personnel, by field of science: Engineering and Technology",
        "R&D personnel, by field of science: Medical Sciences",
        "R&D personnel, by field of science: Agricultural Sciences",
        "R&D personnel, by field of science: Social Sciences",
        "R&D personnel, by field of science: Humanities"
      )
    ),
    col_trnsp_renamefrom = NULL,
    col_trnsp_renameto = NULL,
    col_filter_str = ""
  ),
  el=list(
    col_value = "Βασικοί Δείκτες για την Έρευνα και Ανάπτυξη, Ετήσια",
    col_date  = "ΕΤΟΣ",    
    col_trnsp = list("ΔΕΙΚΤΗΣ"),
    col_trnsp_colnames = list(
      c(
        "Ερευνητικό δυναμικό, κατά τομέα επιστήμης: Θετικές Επιστήμες",
        "Ερευνητικό δυναμικό, κατά τομέα επιστήμης: Επιστήμες Μηχανικού",
        "Ερευνητικό δυναμικό, κατά τομέα επιστήμης: Ιατρικές Επιστήμες",
        "Ερευνητικό δυναμικό, κατά τομέα επιστήμης: Αγροτικές Επιστήμες",
        "Ερευνητικό δυναμικό, κατά τομέα επιστήμης: Κοινωνικές Επιστήμες",
        "Ερευνητικό δυναμικό, κατά τομέα επιστήμης: Ανθρωπιστικές Επιστήμες"
      )
    ),
    col_trnsp_renamefrom = NULL,
    col_trnsp_renameto = NULL,
    col_filter_str = ""
  )
)

# ######## FIGURE OPTIONS
options_fig <- list(
  title = list(
    en="R & D Personnel by Field of Science",
    el="Ερευνητικό Δυναμικό κατά Τομέα Επιστήμης"
  ),
  gen=list(    
    margin_b = list(l = 100, r = 100, b = 50, t = 50), # figure margin from border
    standoff = 10,           # distance axes labels from axes
    chart_type = "bar",     # "bar" or "line"
    bar_mode = "stack"      #  in case chart_type = "bar": stack or group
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
    y = -0.06,
    xanchor = "center",
    yanchor = "top",
    orientation = "h"
    # itemwidth = 40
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
    xaxis_rs_t = "date",    # type of rangeslider
    xaxis_rs_c = "white",   # background color of rangeslider
    xaxis_rs_s = 0.03       # thicness of rangeslider
  ), 
  yaxis = list(
    en = list(title = "Full time equivalent", 
              tickformat = ",.0f",
              tickmode = "linear",
              tick0 = 0,
              dtick = 500,
              ticks = "outside",
              ticklen = 8,
              tickcolor = "transparent"),
    el = list(title = "Ισοδύναμο πλήρους\nαπασχόλησης", 
              tickformat = ",.0f",
              tickmode = "linear",
              tick0 = 0,
              dtick = 500,
              ticks = "outside",
              ticklen = 8,
              tickcolor = "transparent")
  ),
  use_annotations = TRUE,
  annotations = list( # for y-axis label to appear at the top, where the axis arrow ends
    x = 0,
    y = 1,
    xref = "paper",
    yref = "paper",
    showarrow = FALSE,
    xanchor = "center",
    yanchor = "top"
  ),
  trace = list(
    list(
      en=list(
        yaxis_h = "Natural Sciences",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "Natural Sciences",   # hover header (y-axis)
        name = "Natural Sciences"
      ),
      el=list(
        yaxis_h = "Θετικές Επιστήμες",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "Θετικές Επιστήμες",   # hover header (y-axis)
        name = "Θετικές Επιστήμες"
      ),
      hover_f = "{y:.0f}",    # y-values display format
      type = 'bar',       # line graph, bar chart, etc...

      # --- BAR GRAPH options - in case of a bar chart
      bar_c = '#FFAD2D', # bar color
      
      # --- LINE GRAPH options  - in case of a line chart
      mode = 'lines+markers', # line mode
      line_t  = 'solid',      # line type
      line_c  = '#FFAD2D',  # line color
      line_s  = 2,            # line size
      point_t = 'circle',     # points type
      point_c = '#FFAD2D',  # points color
      point_s = 5             # points size
    )
    ,
    list(
      en=list(
        yaxis_h = "Engineering and Technology",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "Engineering and Technology",   # hover header (y-axis)
        name = "Engineering and Technology"
      ),
      el=list(
        yaxis_h = "Επιστήμες Μηχανικού",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "Επιστήμες Μηχανικού",  # hover header (y-axis)
        name = "Επιστήμες Μηχανικού"
      ),
      hover_f = "{y:.0f}",    # y-values display format
      type = 'bar',       # line graph, bar chart, etc...

      # --- BAR GRAPH options - in case of a bar chart
      bar_c = '#31576F', # bar color
      
      # --- LINE GRAPH options  - in case of a line chart
      mode = 'lines+markers', # line mode
      line_t  = 'solid',      # line type
      line_c  = '#31576F',  # line color
      line_s  = 2,            # line size
      point_t = 'circle',     # points type
      point_c = '#31576F',  # points color
      point_s = 5             # points size
    )
    ,
    list(
      en=list(
        yaxis_h = "Medical Sciences",  # y-axis header
        buttn_h = "",    # button header
        hover_h = "Medical Sciences",   # hover header (y-axis)
        name = "Medical Sciences"
      ),
      el=list(
        yaxis_h = "Ιατρικές Επιστήμες",  # y-axis header
        buttn_h = "",   # button header
        hover_h = "Ιατρικές Επιστήμες",   # hover header (y-axis)
        name= "Ιατρικές Επιστήμες"
      ),
      hover_f = "{y:.0f}",    # y-values display format
      type = 'bar',       # line graph, bar chart, etc...

      # --- BAR GRAPH options - in case of a bar chart
      bar_c = '#942514', # bar color
      
      # --- LINE GRAPH options  - in case of a line chart
      mode = 'lines+markers', # line mode
      line_t  = 'solid',      # line type
      line_c  = '#942514',  # line color
      line_s  = 2,            # line size
      point_t = 'circle',     # points type
      point_c = '#942514',  # points color
      point_s = 5             # points size
    )
    ,
    list(
      en=list(
        yaxis_h = "Agricultural Sciences",  # y-axis header
        buttn_h = "" ,   # button header
        hover_h = "Agricultural Sciences",   # hover header (y-axis)
        name = "Agricultural Sciences"
      ),
      el=list(
        yaxis_h = "Αγροτικές Επιστήμες",  # y-axis header
        buttn_h = "" ,   # button header
        hover_h = "Αγροτικές Επιστήμες",   # hover header (y-axis)
        name = "Αγροτικές Επιστήμες"
      ),
      hover_f = "{y:.0f}",    # y-values display format
      type = 'bar',       # line graph, bar chart, etc...

      # --- BAR GRAPH options - in case of a bar chart
      bar_c = '#7A8B99', # bar color
      
      # --- LINE GRAPH options  - in case of a line chart
      mode = 'lines+markers', # line mode
      line_t  = 'solid',      # line type
      line_c  = '#7A8B99',  # line color
      line_s  = 2,            # line size
      point_t = 'circle',     # points type
      point_c = '#7A8B99',  # points color
      point_s = 5             # points size
    )
    ,
    list(
      en=list(
        yaxis_h = "Social Sciences",  # y-axis header
        buttn_h = "" ,   # button header
        hover_h = "Social Sciences",   # hover header (y-axis)
        name = "Social Sciences"
      ),
      el=list(
        yaxis_h = "Κοινωνικές Επιστήμες",  # y-axis header
        buttn_h = "" ,   # button header
        hover_h = "Κοινωνικές Επιστήμες",   # hover header (y-axis)
        name = "Κοινωνικές Επιστήμες"
      ),
      hover_f = "{y:.0f}",    # y-values display format
      type = 'bar',       # line graph, bar chart, etc...
      
      # --- BAR GRAPH options - in case of a bar chart
      bar_c = '#4FA3C1', # bar color

      # --- LINE GRAPH options  - in case of a line chart
      mode = 'lines+markers', # line mode
      line_t  = 'solid',      # line type
      line_c  = '#4FA3C1',  # line color
      line_s  = 2,            # line size
      point_t = 'circle',     # points type
      point_c = '#4FA3C1',  # points color
      point_s = 5             # points size
    )
    ,
    list(
      en=list(
        yaxis_h = "Humanities",  # y-axis header
        buttn_h = "" ,   # button header
        hover_h = "Humanities",   # hover header (y-axis)
        name = "Humanities"
      ),
      el=list(
        yaxis_h = "Ανθρωπιστικές Επιστήμες",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "Ανθρωπιστικές Επιστήμες",   # hover header (y-axis)
        name = "Ανθρωπιστικές Επιστήμες"
      ),
      hover_f = "{y:.0f}",    # y-values display format
      type = 'bar',       # line graph, bar chart, etc...

      # --- BAR GRAPH options - in case of a bar chart
      bar_c = '#6E8E3A', # bar color
      
      # --- LINE GRAPH options  - in case of a line chart
      mode = 'lines+markers', # line mode
      line_t  = 'solid',      # line type
      line_c  = '#6E8E3A',  # line color
      line_s  = 2,            # line size
      point_t = 'circle',     # points type
      point_c = '#6E8E3A',  # points color
      point_s = 5             # points size
    )
  ),
  onRender = list(
    ADD_BORDER = list(TRUE, "1px solid black"), # border style
    ADD_INSET = list(TRUE, "10px 100px 10px 100px") # border style
    # , 
    # ADD_MARGIN = list(TRUE, c('10px','100px','10px','100px')) # margins clockside from top - unused, replaced by inset=20px in prependContent function
  )  
)
