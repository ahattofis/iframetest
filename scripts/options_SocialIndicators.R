# ######## PX FILE DOWNLOAD OPTIONS
options_api <- list(
  en=list(
    subtheme = "SocialIndicators",
    db = "https://cystatdb.cystat.gov.cy:443/api/v1/en/8.CYSTAT-DB/",
    pxf = "Living Conditions, Social Protection/SurveyOnIncomeAndLivingConditionsOfTheHouseholdsEU-SILC/AtRiskOfPovertyOrSocialExclusionAROPE/1901010E.px",
    user_link ="https://cystatdb.cystat.gov.cy:443/sq/83bec2b6-e62e-40b1-b7ab-febc137f3906"
  ),
  el=list(
    subtheme = "SocialIndicators",
    db = "https://cystatdb.cystat.gov.cy:443/api/v1/el/8.CYSTAT-DB/",
    pxf = "Living Conditions, Social Protection/SurveyOnIncomeAndLivingConditionsOfTheHouseholdsEU-SILC/AtRiskOfPovertyOrSocialExclusionAROPE/1901010G.px",
    user_link ="https://cystatdb.cystat.gov.cy:443/sq/eb9ab112-3c83-4c7c-a619-01e9e55839da"
  )
)

# ######## PX FILE EDIT OPTIONS
options_pxf <- list(
  en=list(
    col_value   = "At-Risk-of-Poverty or Social Exclusion Rate (AROPE) by Age and Sex, (EU 2030 Target), Annual",
    col_date    = "YEAR",
    col_trnsp = list("`AGE GROUP`"),    
    col_trnsp_colnames = list(c("Total population", "0-17", "18-64", "65+")), 
    col_trnsp_renamefrom = NULL,
    col_trnsp_renameto = NULL,
    col_filter_str = "dt <- dt[SEX == 'Total']"
  ),
  el=list(
    col_value   = "Ποσοστό Κινδύνου Φτώχιας ή Κοινωνικού Αποκλεισμού (AROPE) κατά Ηλικία και Φύλο, (Στόχος ΕΕ 2030), Ετήσια",
    col_date    = "ΕΤΟΣ",
    col_trnsp = list("`ΗΛΙΚΙΑ`"),
    col_trnsp_colnames = list(c("Σύνολο πληθυσμού", "0-17", "18-64", "65+")),  
    col_trnsp_renamefrom = NULL,
    col_trnsp_renameto = NULL,
    col_filter_str = "dt <- dt[ΦΥΛΟ == 'Σύνολο']"
  )
)

# ######## FIGURE OPTIONS
options_fig <- list(
  title = list(
    en = "At-Risk-of-Poverty or Social Exclusion Rate (AROPE) by Age",
    el = "Ποσοστό Κινδύνου Φτώχιας ή Κοινωνικού Αποκλεισμού (AROPE) κατά Ηλικία"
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
    y = -0.07,
    xanchor = "center",
    yanchor = "top",
    orientation = "h",
    itemwidth = 60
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
    en = list(title = "%",
              tickformat = ",.0f",
              tickmode = "linear",
              tick0 = 0,
              dtick = 5,
              ticks = "outside",
              ticklen = 8,
              tickcolor = "transparent"),
    el = list(title = "%",
              tickformat = ",.0f",
              tickmode = "linear",
              tick0 = 0,
              dtick = 5,
              ticks = "outside",
              ticklen = 8,
              tickcolor = "transparent")
  ),
  use_annotations = TRUE,
  annotations = list( # for y-axis label to appear at the top, where the axis arrow ends
    x = -0.01,
    y = 1.04,
    xref = "paper",
    yref = "paper",
    showarrow = FALSE,
    xanchor = "right",
    yanchor = "middle"
  ),
  trace = list(
    list(
      en=list(
        yaxis_h = "Total population",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "Total population",   # hover header (y-axis)
        name = "Total population"
      ),
      el=list(
        yaxis_h = "Σύνολο πληθυσμού",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "Σύνολο πληθυσμού",   # hover header (y-axis)
        name = "Σύνολο πληθυσμού"
      ),
      hover_f = "{y:.1f}",    # y-values display format
      type = 'bar',       # line graph, bar chart, etc...
      
      # --- BAR GRAPH options - in case of a bar chart
      bar_c = '#FFAD2D' # bar color
    ),
    list(
      en=list(
        yaxis_h = "0-17",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "0-17",   # hover header (y-axis)
        name = "0-17"
      ),
      el=list(
        yaxis_h = "0-17",  # y-axis header
        buttn_h = "" ,    # button header
        hover_h = "0-17",   # hover header (y-axis)
        name = "0-17"
      ),
      hover_f = "{y:.1f}",    # y-values display format
      type = 'bar',       # line graph, bar chart, etc...
      
      # --- BAR GRAPH options
      bar_c = '#31576F' # bar color
    ),
    list(
      en=list(
        yaxis_h = "18-64",  # y-axis header
        buttn_h = "",    # button header
        hover_h = "18-64",   # hover header (y-axis)
        name = "18-64"
      ),
      el=list(
        yaxis_h = "18-64",  # y-axis header
        buttn_h = "",   # button header
        hover_h = "18-64",   # hover header (y-axis)
        name = "18-64"
      ),
      hover_f = "{y:.1f}",    # y-values display format
      type = 'bar',       # line graph, bar chart, etc...
      
      # --- BAR GRAPH options
      bar_c = '#4FA3C1'
    ),
    list(
      en=list(
        yaxis_h = "65+",  # y-axis header
        buttn_h = "",    # button header
        hover_h = "65+",   # hover header (y-axis)
        name = "65+"
      ),
      el=list(
        yaxis_h = "65+",  # y-axis header
        buttn_h = "",   # button header
        hover_h = "65+",   # hover header (y-axis)
        name = "65+"
      ),
      hover_f = "{y:.1f}",    # y-values display format
      type = 'bar',       # line graph, bar chart, etc...
      
      # --- BAR GRAPH options
      bar_c = '#7A8B99'
    )
  ),
  onRender = list(
    ADD_BORDER = list(TRUE, "1px solid black"), # border style
    ADD_INSET = list(TRUE, "10px 100px 10px 100px") # border style
    # ,
    # ADD_MARGIN = list(TRUE, c('10px','100px','10px','100px')) # margins clockside from top - unused, replaced by inset=20px in prependContent function
  )
)



