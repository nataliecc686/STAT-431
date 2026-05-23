# Project 2 Checkpoint 2 Start

madagascar <- read.csv(file = "~/Desktop/STAT 431/mg.csv")

madagascarLat <- -18.77
madagascarLon <- 46.85

pal <- colorNumeric(palette = "plasma", domain = madagascar$population)

leaflet() %>%
  setView(lat = madagascarLat, lng = madagascarLon, zoom = 5) %>%
  addProviderTiles("Esri.WorldStreetMap") %>%
  addCircleMarkers(
    data = madagascar,
    radius = 6,
    fillColor = ~pal(population),   
    fillOpacity = 0.8,
    color = "white",              
    weight = 1,                 
    popup = ~paste("Population:", scales::comma(population))
  ) %>%
  addLegend(
    pal = pal,
    values = madagascar$population,
    title = "Population",
    position = "bottomright"
  )


madagascarWithoutAnatananarivo <- madagascar[-1,]

pal2 <- colorNumeric(palette = "plasma", domain = madagascarWithoutAnatananarivo$population)

leaflet() %>%
  setView(lat = madagascarLat, lng = madagascarLon, zoom = 5) %>%
  addProviderTiles("Esri.WorldStreetMap") %>%
  addCircleMarkers(
    data = madagascarWithoutAnatananarivo,
    radius = 6,
    fillColor = ~pal2(population),   
    fillOpacity = 0.8,
    color = "white",              
    weight = 1,                 
    popup = ~paste("Population:", scales::comma(population))
  ) %>%
  addLegend(
    pal = pal2,
    values = madagascarWithoutAnatananarivo$population,
    title = "Population",
    position = "bottomright"
  )
