# ######## PX FILE DOWNLOAD OPTIONS
options_api <- list(
  en=list(
    subtheme = "Agriculture",
    db = "https://cystatdb.cystat.gov.cy:443/api/v1/en/8.CYSTAT-DB/",
    pxf = "Agriculture, Livestock, Fishing/Livestock/0320031E.px",
    user_link = "https://cystatdb.cystat.gov.cy:443/sq/834f81f0-17c0-4696-a127-203fd6a602d8"
  ),
  el=list(
    subtheme = "Agriculture",
    db = "https://cystatdb.cystat.gov.cy:443/api/v1/el/8.CYSTAT-DB/",
    pxf = "Agriculture, Livestock, Fishing/Livestock/0320031G.px",
    user_link = "https://cystatdb.cystat.gov.cy:443/sq/2254255e-5bfc-4d37-a5af-8ccd11a4dc01"
  )
)

# ######## PX FILE EDIT OPTIONS
options_pxf <- list(
  en=list(
    col_value = "Production of Meat, Annual",
    col_date  = "YEAR",     
    col_trnsp = list("`TYPE OF ANIMAL`"),   
    col_trnsp_colnames = list(       
      c(
        "PIGS-Total",
        "GOATS-Total",
        "SHEEP-Total",
        "POULTRY-Total",
        "CATTLE-Total"
      )
    ),
    col_trnsp_renamefrom = NULL,
    col_trnsp_renameto = NULL,
    col_filter_str = "dt <- dt[`MEASURE` == 'Number' & INDICATOR == 'Total weight (tonnes)'][, c('MEASURE', 'INDICATOR') := NULL]"      
  ),
  el=list(
    col_value = "Παραγωγή Κρέατος, Ετήσια",
    col_date  = "ΕΤΟΣ",    
    col_trnsp = list("`ΕΙΔΟΣ ΖΩΟΥ`"),   
    col_trnsp_colnames = list(
      c(
        "ΧΟΙΡΟΙ-Σύνολο",
        "ΑΙΓΟΕΙΔΗ-Σύνολο",
        "ΠΡΟΒΑΤΑ-Σύνολο",
        "ΠΟΥΛΕΡΙΚΑ-Σύνολο",
        "ΒΟΟΕΙΔΗ-Σύνολο"
      )
    ),
    col_trnsp_renamefrom = NULL,
    col_trnsp_renameto = NULL,
    col_filter_str = "dt <- dt[`ΜΕΤΡΟ` == 'Αριθμός' & ΜΕΓΕΘΟΣ == 'Συνολικό βάρος (τόνοι)'][, c('ΜΕΤΡΟ', 'ΜΕΓΕΘΟΣ') := NULL]" 
  )
)

# ######## FIGURE OPTIONS
options_fig <- list(
  title = list(
    en="Production of Meat",
    el="Παραγωγή Κρέατος"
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
    y = -0.07,
    xanchor = "center",
    yanchor = "top",
    orientation = "h",
    itemwidth = 70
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
    dtick = 2,
    xaxis_rs_t = "date",    # type of rangeslider
    xaxis_rs_c = "white",   # background color of rangeslider
    xaxis_rs_s = 0.03       # thicness of rangeslider
  ), 
  yaxis = list(
    en = list(title = "Tonnes", 
              tickformat = ",.0f",
              tickmode = "linear",
              tick0 = 0,
              dtick = 20000,
              ticks = "outside",
              ticklen = 8,
              tickcolor = "transparent"),
    el = list(title = "Τόνοι", 
              tickformat = ",.0f",
              tickmode = "linear",
              tick0 = 0,
              dtick = 20000,
              ticks = "outside",
              ticklen = 8,
              tickcolor = "transparent")   
  ),
  use_annotations = TRUE,
  annotations = list( # for y-axis label to appear at the top, where the axis arrow ends
    x = -0.03,
    y = 1.05,
    xref = "paper",
    yref = "paper",
    showarrow = FALSE,
    xanchor = "center",
    yanchor = "top"
  ),
  trace = list(
    list(
      en=list(
        yaxis_h = "Pigs",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "Pigs",   # hover header (y-axis)
        name = "Pigs"
      ),
      el=list(
        yaxis_h = "Χοίροι",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "Χοίροι",   # hover header (y-axis)
        name = "Χοίροι"
      ),
      hover_f = "{y:,.0f}",    # y-values display format
      type = 'bar',       # line graph, bar chart, etc...
      
      # --- BAR GRAPH options - in case of a bar chart
      bar_c = '#FFAD2D' # bar color
    ),
    list(
      en=list(
        yaxis_h = "Goats",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "Goats",  # hover header (y-axis)
        name = "Goats"
      ),
      el=list(
        yaxis_h = "Αιγοειδή",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "Αιγοειδή",   # hover header (y-axis)
        name = "Αιγοειδή"
      ),
      hover_f = "{y:,.0f}",    # y-values display format
      type = 'bar',       # line graph, bar chart, etc...
      
      # --- BAR GRAPH options - in case of a bar chart
      bar_c = '#31576F' # bar color 
    ),
    list(
      en=list(
        yaxis_h = "Sheep",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "Sheep",   # hover header (y-axis)
        name = "Sheep"
      ),
      el=list(
        yaxis_h = "Πρόβατα",  # y-axis header
        buttn_h = "",   # button header
        hover_h = "Πρόβατα",  # hover header (y-axis)
        name = "Πρόβατα"
      ),
      hover_f = "{y:,.0f}",    # y-values display format
      type = 'bar',       # line graph, bar chart, etc...
      
      # --- BAR GRAPH options - in case of a bar chart
      bar_c = '#4FA3C1' # bar color
    ),
    list(
      en=list(
        yaxis_h = "Poultry",  # y-axis header
        buttn_h = "" ,   # button header
        hover_h = "Poultry",  # hover header (y-axis)
        name = "Poultry"
      ),
      el=list(
        yaxis_h = "Πουλερικά",  # y-axis header
        buttn_h = "" ,   # button header
        hover_h = "Πουλερικά",   # hover header (y-axis)
        name = "Πουλερικά"
      ),
      hover_f = "{y:,.0f}",    # y-values display format
      type = 'bar',       # line graph, bar chart, etc...
      
      # --- BAR GRAPH options - in case of a bar chart
      bar_c = '#7A8B99' # bar color
    ),
    list(
      en=list(
        yaxis_h = "Cattle",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "Cattle",   # hover header (y-axis)
        name = "Cattle"
      ),
      el=list(
        yaxis_h = "Βοοειδή",  # y-axis header
        buttn_h = "" ,   # button header
        hover_h = "Βοοειδή",   # hover header (y-axis)
        name = "Βοοειδή"
      ),
      hover_f = "{y:,.0f}",    # y-values display format
      type = 'bar',       # line graph, bar chart, etc...
      
      # --- BAR GRAPH options - in case of a bar chart
      bar_c = '#6E8E3A' # bar color
    )
  ),
  onRender = list(
    ADD_BORDER = list(TRUE, "1px solid black"), # border style
    ADD_INSET = list(TRUE, "10px 100px 10px 100px") # border style
    # , 
    # ADD_MARGIN = list(TRUE, c('10px','100px','10px','100px')) # margins clockside from top - unused, replaced by inset=20px in prependContent function
  )  
)
