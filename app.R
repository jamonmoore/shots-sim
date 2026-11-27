# Install required packages if needed:
# install.packages("shiny")
# install.packages("ggplot2")
library(shiny)
library(ggplot2)

#############################
### Persistent Opponent Default Values
#############################
opp_default_avg           <- 12.3
opp_default_targetXG      <- 0.10
opp_default_homeShotsAdv  <- 26.5  # percentage
opp_default_homeXGAdv     <- 5     # percentage

opp_default_progressivePass <- 42
opp_default_basicPass       <- 17
opp_default_setPiecePass    <- 17
opp_default_individualPlay  <- 21
opp_default_setPieceKick    <- 3

#############################
### Empirical Data (exactly as provided)
#############################
common_xg_bin <- c(
  "[0,0.01)", "[0.01,0.02)", "[0.02,0.03)", "[0.03,0.04)", "[0.04,0.05)",
  "[0.05,0.06)", "[0.06,0.07)", "[0.07,0.08)", "[0.08,0.09)", "[0.09,0.1)",
  "[0.1,0.11)", "[0.11,0.12)", "[0.12,0.13)", "[0.13,0.14)", "[0.14,0.15)",
  "[0.15,0.16)", "[0.16,0.17)", "[0.17,0.18)", "[0.18,0.19)", "[0.19,0.2)",
  "[0.2,0.21)", "[0.21,0.22)", "[0.22,0.23)", "[0.23,0.24)", "[0.24,0.25)",
  "[0.25,0.26)", "[0.26,0.27)", "[0.27,0.28)", "[0.28,0.29)", "[0.29,0.3)",
  "[0.3,0.31)", "[0.31,0.32)", "[0.32,0.33)", "[0.33,0.34)", "[0.34,0.35)",
  "[0.35,0.36)", "[0.36,0.37)", "[0.37,0.38)", "[0.38,0.39)", "[0.39,0.4)",
  "[0.4,0.41)", "[0.41,0.42)", "[0.42,0.43)", "[0.43,0.44)", "[0.44,0.45)",
  "[0.45,0.46)", "[0.46,0.47)", "[0.47,0.48)", "[0.48,0.49)", "[0.49,0.5)",
  "[0.5,0.51)", "[0.51,0.52)", "[0.52,0.53)", "[0.53,0.54)", "[0.54,0.55)",
  "[0.55,0.56)", "[0.56,0.57)", "[0.57,0.58)", "[0.58,0.59)", "[0.59,0.6)",
  "[0.6,0.61)", "[0.61,0.62)", "[0.62,0.63)", "[0.63,0.64)", "[0.64,0.65)",
  "[0.65,0.66)", "[0.66,0.67)", "[0.67,0.68)", "[0.68,0.69)", "[0.69,0.7)",
  "[0.7,0.71)", "[0.71,0.72)", "[0.72,0.73)", "[0.73,0.74)", "[0.74,0.75)",
  "[0.75,0.76)", "[0.76,0.77)", "[0.77,0.78)", "[0.78,0.79)", "[0.79,0.8)",
  "[0.8,0.81)", "[0.81,0.82)", "[0.82,0.83)", "[0.83,0.84)", "[0.84,0.85)",
  "[0.85,0.86)", "[0.86,0.87)", "[0.87,0.88)", "[0.88,0.89)", "[0.89,0.9)",
  "[0.9,0.91)", "[0.91,0.92)", "[0.92,0.93)", "[0.93,0.94)", "[0.94,0.95)",
  "[0.95,0.96)", "[0.96,0.97)", "[0.97,0.98)", "[0.98,0.99)"
)
lower_seq <- seq(0, 0.98, by = 0.01)
upper_seq <- seq(0.01, 0.99, by = 0.01)

empiricalData <- list(
  "Progressive Pass" = data.frame(
    xg_bin = common_xg_bin,
    lower = lower_seq,
    upper = upper_seq,
    count = c(424, 5756, 7929, 7667, 6859, 5961, 5367, 4871, 4440, 4050,
              3673, 3255, 2953, 2665, 2451, 2343, 1983, 1983, 1892, 1643,
              1535, 1403, 1323, 1210, 1113, 1109, 983, 876, 878, 788,
              752, 713, 699, 612, 611, 517, 540, 492, 449, 422,
              394, 360, 354, 328, 308, 305, 287, 274, 260, 274,
              260, 208, 193, 196, 183, 156, 168, 145, 123, 112,
              124, 113, 88, 108, 99, 71, 78, 76, 66, 65,
              77, 60, 61, 50, 65, 50, 32, 29, 40, 28,
              36, 26, 31, 24, 29, 20, 19, 16, 26, 22,
              17, 21, 12, 12, 13, 8, 8, 3, 1)
  ),
  "Basic Pass" = data.frame(
    xg_bin = common_xg_bin,
    lower = lower_seq,
    upper = upper_seq,
    count = c(3241, 21502, 16170, 11096, 7648, 5595, 4163, 3003, 2613, 2006,
              1733, 1419, 1192, 996, 854, 726, 612, 516, 468, 369,
              338, 296, 274, 241, 199, 195, 175, 142, 140, 107,
              112, 93, 88, 96, 100, 101, 83, 68, 63, 72,
              55, 51, 64, 53, 52, 57, 49, 49, 51, 31,
              30, 42, 27, 24, 19, 26, 15, 16, 19, 14,
              13, 10, 13, 16, 9, 10, 8, 5, 7, 1,
              6, 1, 5, 3, 2, 8, 3, 4, 3, 4,
              1, 4, 4, 2, 2, 0, 0, 0, 0, 0,
              0, 0, 0, 0, 0, 0, 0, 0, 0)
  ),
  "Set Piece Pass" = data.frame(
    xg_bin = common_xg_bin,
    lower = lower_seq,
    upper = upper_seq,
    count = c(1161, 6001, 6432, 5054, 3688, 3228, 2832, 2438, 1966, 1484,
              1303, 1118, 981, 870, 816, 630, 562, 458, 421, 387,
              320, 316, 287, 249, 258, 207, 196, 161, 153, 158,
              135, 151, 120, 113, 101, 96, 87, 71, 81, 66,
              62, 48, 63, 54, 51, 53, 39, 43, 39, 38,
              32, 27, 29, 33, 28, 30, 24, 14, 27, 26,
              23, 14, 13, 16, 9, 10, 8, 5, 7, 1,
              6, 1, 5, 3, 2, 8, 3, 4, 3, 4,
              1, 4, 4, 2, 2, 0, 0, 0, 0, 0,
              0, 0, 0, 0, 0, 0, 0, 0, 0)
  ),
  "Individual Play" = data.frame(
    xg_bin = common_xg_bin,
    lower = lower_seq,
    upper = upper_seq,
    count = c(3723, 12347, 9187, 6610, 4822, 3705, 2917, 2461, 2112, 1788,
              1518, 1335, 1207, 1125, 927, 880, 782, 714, 671, 596,
              569, 500, 486, 444, 411, 404, 350, 365, 378, 334,
              342, 299, 286, 257, 272, 267, 245, 247, 230, 204,
              227, 229, 202, 163, 152, 169, 179, 172, 164, 136,
              147, 154, 146, 133, 120, 101, 102, 82, 90, 79,
              81, 59, 62, 58, 64, 64, 57, 55, 48, 43,
              41, 45, 33, 46, 28, 37, 34, 25, 26, 32,
              39, 25, 27, 23, 16, 17, 25, 22, 33, 23,
              26, 19, 23, 23, 27, 22, 22, 9, 1)
  ),
  "Set Piece Kick" = data.frame(
    xg_bin = common_xg_bin,
    lower = lower_seq,
    upper = upper_seq,
    count = c(
      15, 332, 3246, 2407, 994, 834, 1204, 1198, 916, 823,
      669, 479, 259, 139, 65, 45, 14, 13, 8, 7,
      4, 3, 2, 4, 4, 4, 4, 1, 1, 4,
      1, 1, 2, 1, 3, 1, 1, 1, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0
    )
  )
)

#############################
### New Aggregated Basic Distribution Function with Modified Nonlinear Transformation
#############################
# For target 0.10 the transformation is the identity.
# For targets above 0.10, we force the shape to mimic that produced by a fixed target of 0.16.
# For targets below 0.10, we force the shape to mimic that produced by a fixed target of 0.04.
# Then we scale the overall mean to equal the input target.
# Also, for the default target we sample each bin’s midpoint exactly.
sampleNonPenaltyXG_basic <- function(n, targetXG) {
  counts_matrix <- cbind(
    empiricalData[["Progressive Pass"]]$count,
    empiricalData[["Basic Pass"]]$count,
    empiricalData[["Set Piece Pass"]]$count,
    empiricalData[["Individual Play"]]$count,
    empiricalData[["Set Piece Kick"]]$count
  )
  aggregated_counts <- rowSums(counts_matrix)
  # Replace any zero counts with a small epsilon so that every bin has a nonzero probability.
  aggregated_counts[aggregated_counts == 0] <- 0.0001
  total <- sum(aggregated_counts)
  cum_counts <- cumsum(aggregated_counts)
  cum_prob <- cum_counts / total
  xg_vals <- numeric(n)
  for (i in seq_len(n)) {
    u <- runif(1)
    bin_index <- which(u <= cum_prob)[1]
    lower <- lower_seq[bin_index]
    upper <- upper_seq[bin_index]
    if (abs(targetXG - 0.10) < 1e-6) {
      # For target = 0.10, use the bin midpoint exactly.
      raw_val <- (lower + upper) / 2
    } else {
      raw_val <- runif(1, min = lower, max = upper)
    }
    xg_vals[i] <- raw_val
  }
  transform_basic_xg_mod <- function(x, input_target, base = 0.1, mid = 0.43) {
    if (abs(input_target - 0.10) < 1e-6) {
      return(x)  # identity mapping for target 0.10
    }
    fixed_target <- if (input_target > 0.10) 0.16 else 0.04
    y_initial <- ifelse(x < base,
                        x * (fixed_target / base),
                        ifelse(x <= mid,
                               fixed_target + (x - base) * ((mid - fixed_target) / (mid - base)),
                               x))
    current_mean <- mean(y_initial)
    scale_factor <- if (current_mean > 0) input_target / current_mean else 1
    y_final <- y_initial * scale_factor
    pmin(y_final, 0.99)
  }
  xg_vals <- transform_basic_xg_mod(xg_vals, targetXG)
  round(xg_vals, 3)
}

sampleNonPenaltyXG <- function(n) {
  sampleNonPenaltyXG_basic(n, input$targetXG)
}

#############################
### Other Simulation Functions (unchanged)
#############################
shiftParams <- c(
  "Progressive Pass" = 0.005,
  "Basic Pass"       = 0.005,
  "Set Piece Pass"   = 0.005,
  "Individual Play"  = 0.005,
  "Set Piece Kick"   = 0.005
)

simulateCategoryXG_empirical <- function(category) {
  data_cat <- empiricalData[[category]]
  data_cat$cum_count <- cumsum(data_cat$count)
  total <- sum(data_cat$count)
  data_cat$cum_prob <- data_cat$cum_count / total
  u <- runif(1)
  bin_index <- which(u <= data_cat$cum_prob)[1]
  lower <- data_cat$lower[bin_index]
  upper <- data_cat$upper[bin_index]
  xg_val <- runif(1, min = lower, max = upper)
  xg_val <- min(xg_val + shiftParams[category], 1)
  return(xg_val)
}

simulateCategoryXG_adv <- function(category) {
  simulateCategoryXG_empirical(category)
}

sampleNonPenaltyXG_adv <- function(n, targetXG) {
  sampleNonPenaltyXG_basic(n, targetXG)
}

transform_xg_piecewise <- function(x, target) {
  threshold <- 0.15
  p1 <- 1.7
  p2 <- 0.9
  y <- ifelse(x < threshold,
              threshold * (x / threshold)^p1,
              threshold + (1 - threshold) * (((x - threshold) / (1 - threshold))^p2))
  current_mean <- mean(y)
  scale <- target / current_mean
  y <- y * scale
  pmin(pmax(y, 0), 1)
}

#############################
### Generate Home/Away Schedule
#############################
generateSchedule <- function(gamesInSeason, seasons) {
  schedule <- c()
  for (season in 1:seasons) {
    n <- gamesInSeason
    num_home <- floor(n / 2)
    num_away <- n - num_home
    season_sched <- c(rep("Home", num_home), rep("Away", num_away))
    season_sched <- sample(season_sched)
    schedule <- c(schedule, season_sched)
  }
  schedule
}

#############################
### Shiny UI
#############################
ui <- fluidPage(
  titlePanel("Soccer Shots and xG Simulator"),
  sidebarLayout(
    sidebarPanel(
      numericInput("gamesInSeason", "Games in Season:", value = 34, min = 1),
      numericInput("seasons", "# of Seasons:", value = 100, min = 1),
      numericInput("avg", "Target Average Shots per Game:", value = 12.3, min = 0, step = 0.1),
      numericInput("targetXG", "Target Average Non-Penalty xG per Shot:", value = 0.10, min = 0, max = 1, step = 0.01),
      numericInput("homeShotsAdv", "Home Shots Advantage (%)", value = 26.5, min = 0, max = 100, step = 0.1),
      numericInput("homeXGAdv", "Home xG Advantage (%)", value = 5, min = 0, max = 100, step = 0.1),
      selectInput("mode", "Mode", choices = c("Basic", "Advanced - 5 Categories"), selected = "Basic"),
      conditionalPanel(
        condition = "input.mode == 'Advanced - 5 Categories'",
        fluidRow(
          column(6, numericInput("progressivePass", "Progressive Pass (%)", value = 42, min = 0, max = 100, width = "80px")),
          column(6, numericInput("basicPass", "Basic Pass (%)", value = 17, min = 0, max = 100, width = "80px"))
        ),
        fluidRow(
          column(4, numericInput("setPiecePass", "Set Piece Pass (%)", value = 17, min = 0, max = 100, width = "80px")),
          column(4, numericInput("individualPlay", "Individual Play (%)", value = 21, min = 0, max = 100, width = "80px")),
          column(4, numericInput("setPieceKick", "Set Piece Kick (%)", value = 3, min = 0, max = 100, width = "80px"))
        ),
        textOutput("catValidation")
      ),
      actionButton("simulate", "Simulate")
    ),
    mainPanel(
      h4(textOutput("randomShot")),
      h5(textOutput("totalsLabel")),
      h5(textOutput("seasonStats")),
      h5(textOutput("seasonResultStats")),
      h5(textOutput("xgStats")),
      # NEW: xG Bucket Statistics label for six major buckets:
      h5(textOutput("xgBucketStats")),
      fluidRow(
        column(6, plotOutput("histGoals", height = "500px")),
        column(6, plotOutput("histTotalXG", height = "500px"))
      ),
      fluidRow(
        column(6, plotOutput("histPlotHome", height = "500px")),
        column(6, plotOutput("histPlotAway", height = "500px"))
      ),
      fluidRow(
        column(6, plotOutput("histXGHome", height = "500px")),
        column(6, plotOutput("histXGAway", height = "500px"))
      ),
      fluidRow(
        column(12, plotOutput("histSeasonGoals", height = "500px"))
      ),
      fluidRow(
        column(4, plotOutput("histWins", height = "300px")),
        column(4, plotOutput("histPoints", height = "300px")),
        column(4, plotOutput("histGoalDiff", height = "300px"))
      ),
      conditionalPanel(
        condition = "input.mode == 'Advanced - 5 Categories'",
        fluidRow(
          column(4, plotOutput("histCat1", height = "300px")),
          column(4, plotOutput("histCat2", height = "300px")),
          column(4, plotOutput("histCat3", height = "300px"))
        ),
        fluidRow(
          column(4, plotOutput("histCat4", height = "300px")),
          column(4, plotOutput("histCat5", height = "300px"))
        )
      )
    )
  )
)

#############################
### Shiny Server
#############################
server <- function(input, output, session) {
  
  # For troubleshooting, temporarily disable home advantage:
  local_homeShotsAdv <- 0
  local_homeXGAdv <- 0
  
  output$catValidation <- renderText({
    req(input$progressivePass, input$basicPass, input$setPiecePass, input$individualPlay, input$setPieceKick)
    totalCats <- input$progressivePass + input$basicPass + input$setPiecePass + input$individualPlay + input$setPieceKick
    if (!is.na(totalCats) && totalCats != 100) {
      paste("Warning: The five category percentages must add up to 100. Current total:", totalCats)
    } else {
      ""
    }
  })
  
  output$randomShot <- renderText({
    sim <- simData()
    shots <- sim$shots
    if(length(shots) > 0) {
      game_index <- sample(seq_along(shots), 1)
      game_shots <- shots[game_index]
      shot_xg <- if(!is.na(game_shots) && game_shots > 0) {
        game <- sim$xg_list[[game_index]]
        if(length(game$xg) > 0) sample(game$xg, 1) else NA
      } else NA
    } else {
      game_index <- NA; game_shots <- NA; shot_xg <- NA
    }
    pen_count <- sum(unlist(lapply(sim$xg_list, function(game) {
      if(length(game$penalty) > 0) game$penalty else 0
    })), na.rm = TRUE)
    paste("Random Game", game_index, "had", game_shots, 
          "shots; a randomly selected shot had an xG of", shot_xg,
          ". Total penalty shots in simulation:", pen_count)
  })
  
  output$totalsLabel <- renderText({
    sim <- simData()
    total_normal_goals <- sum(sim$team_normal_goals, na.rm = TRUE)
    total_penalty_goals <- sum(sim$team_penalty_goals, na.rm = TRUE)
    total_team_own <- sum(sim$team_own_goals, na.rm = TRUE)
    total_xg <- round(sum(sim$total_xg_by_game, na.rm = TRUE), 2)
    paste("Team Goals (Excluding Penalties & Own Goals):", total_normal_goals, 
          "(Penalty Goals:", total_penalty_goals, ", Own Goals:", total_team_own, ")",
          "| Total xG (Excluding Penalties & Own Goals):", total_xg)
  })
  
  output$seasonStats <- renderText({
    sim <- simData()
    season_goals <- sim$team_goals_by_season
    season_xg <- sim$season_total_xg
    avg_goals_season <- round(mean(season_goals, na.rm = TRUE), 3)
    med_goals_season <- round(median(season_goals, na.rm = TRUE), 3)
    avg_xg_season <- round(mean(season_xg, na.rm = TRUE), 3)
    med_xg_season <- round(median(season_xg, na.rm = TRUE), 3)
    paste("Season Stats: Avg Goals/Season:", avg_goals_season, 
          "| Med Goals/Season:", med_goals_season,
          "| Avg Total xG/Season:", avg_xg_season,
          "| Med Total xG/Season:", med_xg_season)
  })
  
  output$seasonResultStats <- renderText({
    sim <- simData()
    avg_wins <- round(mean(sim$wins_by_season, na.rm = TRUE), 1)
    avg_draws <- round(mean(sim$draws_by_season, na.rm = TRUE), 1)
    avg_losses <- round(mean(sim$losses_by_season, na.rm = TRUE), 1)
    avg_points <- round(mean(sim$points_by_season, na.rm = TRUE), 1)
    avg_gd <- round(mean(sim$goalDiff_by_season, na.rm = TRUE), 1)
    paste("Season Averages: Wins:", avg_wins, 
          "| Draws:", avg_draws, 
          "| Losses:", avg_losses, 
          "| Points:", avg_points, 
          "| Goal Differential:", avg_gd)
  })
  
  output$xgStats <- renderText({
    sim <- simData()
    overall_xg <- sim$overall_xg
    non_penalty_xg <- overall_xg[overall_xg != 0.760]
    avg_xg <- round(mean(non_penalty_xg, na.rm = TRUE), 3)
    med_xg <- round(median(non_penalty_xg, na.rm = TRUE), 3)
    paste("Overall Non-Penalty Average xG per Shot:", avg_xg, 
          "| Median Non-Penalty xG per Shot:", med_xg)
  })
  
  # NEW: xG Bucket Statistics Label (six major buckets, excluding penalty (0.760) and zeros)
  output$xgBucketStats <- renderText({
    sim <- simData()
    xg_vals <- sim$overall_xg
    valid <- xg_vals[xg_vals > 0 & xg_vals != 0.760]
    n_total <- length(valid)
    if(n_total == 0) return("No non-zero non-penalty xG values.")
    b1 <- sum(valid >= 0 & valid < 0.1) / n_total * 100
    b2 <- sum(valid >= 0.1 & valid < 0.2) / n_total * 100
    b3 <- sum(valid >= 0.2 & valid < 0.3) / n_total * 100
    b4 <- sum(valid >= 0.3 & valid < 0.4) / n_total * 100
    b5 <- sum(valid >= 0.4 & valid < 0.5) / n_total * 100
    b6 <- sum(valid >= 0.5) / n_total * 100
    paste0("xG Bucket Distribution (% of non-penalty, non-zero shots):\n",
           "0.00-0.1: ", round(b1,1), "%, ",
           "0.1-0.2: ", round(b2,1), "%, ",
           "0.2-0.3: ", round(b3,1), "%, ",
           "0.3-0.4: ", round(b4,1), "%, ",
           "0.4-0.5: ", round(b5,1), "%, ",
           ">0.5: ", round(b6,1), "%")
  })
  
  simData <- eventReactive(input$simulate, {
    penalty_rate <- 0.0125
    p_own <- 0.03
    
    gamesInSeason <- input$gamesInSeason
    seasons <- input$seasons
    n_total_games <- gamesInSeason * seasons
    m_emp <- 0.1045
    
    homeShotsAdv <- local_homeShotsAdv
    homeXGAdv <- local_homeXGAdv
    
    schedule <- generateSchedule(gamesInSeason, seasons)
    
    #############################
    ### Opponent Simulation
    #############################
    opp_targetXG <- numeric(n_total_games)
    for(i in 1:n_total_games) {
      if(!is.na(schedule[i]) && schedule[i] == "Home") {
        opp_targetXG[i] <- opp_default_targetXG * (1 - opp_default_homeXGAdv/100)
      } else {
        opp_targetXG[i] <- opp_default_targetXG * (1 + opp_default_homeXGAdv/100)
      }
    }
    opp_shots <- numeric(n_total_games)
    for(i in 1:n_total_games) {
      if(!is.na(schedule[i]) && schedule[i] == "Home") {
        opp_shots[i] <- opp_default_avg * (1 - opp_default_homeShotsAdv/100)
      } else {
        opp_shots[i] <- opp_default_avg * (1 + opp_default_homeShotsAdv/100)
      }
    }
    opp_actual_shots <- rpois(n_total_games, lambda = opp_shots)
    opp_actual_shots[opp_actual_shots < 1] <- 1
    
    total_xg_by_game <- numeric(n_total_games)
    
    opp_xg_list <- vector("list", n_total_games)
    opp_normal_goals_raw <- numeric(n_total_games)
    opp_penalty_goals <- numeric(n_total_games)
    for(i in 1:n_total_games) {
      n_shots <- opp_actual_shots[i]
      if(n_shots <= 0) {
        opp_xg_list[[i]] <- list(xg = numeric(0), penalty = numeric(0))
        opp_normal_goals_raw[i] <- 0
        next
      }
      is_penalty <- rbinom(n_shots, size = 1, prob = penalty_rate)
      xg_values <- numeric(n_shots)
      non_pen_idx <- which(is_penalty == 0)
      if(length(non_pen_idx) > 0) {
        if(input$mode == "Advanced - 5 Categories") {
          cat_names <- c("Progressive Pass", "Basic Pass", "Set Piece Pass", "Individual Play", "Set Piece Kick")
          opp_cat_probs <- c(opp_default_progressivePass, opp_default_basicPass, opp_default_setPiecePass,
                             opp_default_individualPlay, opp_default_setPieceKick) / 100
          advanced_out <- sapply(non_pen_idx, function(j) {
            category <- sample(cat_names, size = 1, prob = opp_cat_probs)
            xg_val <- simulateCategoryXG_adv(category)
            c(xg = xg_val)
          }, simplify = "matrix")
          if(!is.matrix(advanced_out)) {
            advanced_out <- matrix(advanced_out, nrow = 1)
          }
          if(is.null(dimnames(advanced_out))) {
            dimnames(advanced_out) <- list("xg", NULL)
          }
          xg_values[non_pen_idx] <- round(as.numeric(advanced_out["xg", ]), 3)
          adjustment <- 0.008
          xg_values[non_pen_idx] <- pmax(0, xg_values[non_pen_idx] - adjustment)
        } else {
          raw_xg <- sampleNonPenaltyXG_basic(length(non_pen_idx), opp_targetXG[i])
          xg_values[non_pen_idx] <- raw_xg
        }
      }
      pen_idx <- which(is_penalty == 1)
      if(length(pen_idx) > 0) {
        xg_values[pen_idx] <- 0.760
        opp_penalty_goals[i] <- sum(sapply(pen_idx, function(x) {
          prob_val <- 0.760
          if(is.finite(prob_val) && prob_val >= 0 && prob_val <= 1) rbinom(1, 1, prob_val) else 0
        }))
      }
      xg_values[!is.finite(xg_values)] <- 0
      opp_xg_list[[i]] <- list(xg = xg_values, penalty = is_penalty)
      opp_scoring <- if(length(non_pen_idx) > 0) {
        sum(sapply(non_pen_idx, function(idx) {
          prob_val <- xg_values[idx]
          if(is.finite(prob_val) && prob_val >= 0 && prob_val <= 1) rbinom(1, 1, prob_val) else 0
        }))
      } else 0
      opp_normal_goals_raw[i] <- opp_scoring
    }
    opp_own_goals <- sapply(opp_normal_goals_raw, function(scoring) {
      if(is.finite(scoring) && scoring >= 0 && scoring <= 1) rbinom(1, scoring, p_own) else 0
    })
    opp_normal_goals <- opp_normal_goals_raw - opp_own_goals
    
    #############################
    ### Team Simulation
    #############################
    adj_shots <- numeric(n_total_games)
    adj_xg <- numeric(n_total_games)
    for(i in 1:n_total_games) {
      if(!is.na(schedule[i]) && schedule[i] == "Home") {
        adj_shots[i] <- input$avg * (1 + homeShotsAdv/100)
        adj_xg[i]    <- input$targetXG * (1 + homeXGAdv/100)
      } else {
        adj_shots[i] <- input$avg * (1 - homeShotsAdv/100)
        adj_xg[i]    <- input$targetXG * (1 - homeXGAdv/100)
      }
    }
    shots <- rpois(n_total_games, lambda = adj_shots)
    shots[shots < 1] <- 1
    
    xg_list <- mapply(function(n_shots, game_target_xg) {
      is_penalty <- rbinom(n_shots, size = 1, prob = penalty_rate)
      xg_values <- numeric(n_shots)
      cat_values <- rep(NA, n_shots)
      non_pen_idx <- which(is_penalty == 0)
      if(length(non_pen_idx) > 0) {
        if(input$mode == "Advanced - 5 Categories") {
          cat_names <- c("Progressive Pass", "Basic Pass", "Set Piece Pass", "Individual Play", "Set Piece Kick")
          team_cat_probs <- c(input$progressivePass, input$basicPass, input$setPiecePass, 
                              input$individualPlay, input$setPieceKick) / 100
          advanced_out <- sapply(non_pen_idx, function(i) {
            category <- sample(cat_names, size = 1, prob = team_cat_probs)
            xg_val <- simulateCategoryXG_adv(category)
            c(xg = xg_val)
          }, simplify = "matrix")
          if(!is.matrix(advanced_out)) {
            advanced_out <- matrix(advanced_out, nrow = 1)
          }
          if(is.null(dimnames(advanced_out))) {
            dimnames(advanced_out) <- list("xg", NULL)
          }
          xg_values[non_pen_idx] <- round(as.numeric(advanced_out["xg", ]), 3)
          adjustment <- 0.008
          xg_values[non_pen_idx] <- pmax(0, xg_values[non_pen_idx] - adjustment)
        } else {
          raw_xg <- sampleNonPenaltyXG_basic(length(non_pen_idx), input$targetXG)
          xg_values[non_pen_idx] <- raw_xg
        }
      }
      pen_idx <- which(is_penalty == 1)
      if(length(pen_idx) > 0) {
        xg_values[pen_idx] <- 0.760
      }
      xg_values[!is.finite(xg_values)] <- 0
      list(xg = xg_values, penalty = is_penalty, cat = cat_values)
    }, shots, adj_xg, SIMPLIFY = FALSE)
    
    overall_xg <- unlist(lapply(xg_list, function(game) game$xg))
    
    total_xg_by_game <- numeric(n_total_games)
    team_scoring_raw <- numeric(n_total_games)
    team_penalty_goals <- numeric(n_total_games)
    for(i in 1:n_total_games) {
      game <- xg_list[[i]]
      if(is.null(game$xg) || length(game$xg) == 0) {
        team_scoring_raw[i] <- 0
        team_penalty_goals[i] <- 0
        total_xg_by_game[i] <- 0
        next
      }
      pen_idx <- which(game$penalty == 1)
      team_penalty_goals[i] <- if(length(pen_idx) > 0) {
        sum(sapply(pen_idx, function(x) {
          prob_val <- 0.760
          if(is.finite(prob_val) && prob_val >= 0 && prob_val <= 1) rbinom(1, 1, prob_val) else 0
        }))
      } else 0
      non_pen_idx <- which(game$penalty == 0)
      team_scoring_raw[i] <- if(length(non_pen_idx) > 0) {
        sum(sapply(non_pen_idx, function(x) {
          prob_val <- game$xg[x]
          if(is.finite(prob_val) && prob_val >= 0 && prob_val <= 1) rbinom(1, 1, prob_val) else 0
        }))
      } else 0
      total_xg_by_game[i] <- sum(game$xg, na.rm = TRUE)
    }
    team_own_goals <- sapply(team_scoring_raw, function(scoring) {
      if(is.finite(scoring) && scoring >= 0 && scoring <= 1) rbinom(1, scoring, p_own) else 0
    })
    team_normal_goals <- team_scoring_raw - team_own_goals
    
    #############################
    ### Effective Goals and Results
    #############################
    effective_team_goals <- team_normal_goals + opp_own_goals
    effective_opp_goals <- opp_normal_goals + team_own_goals
    
    result <- numeric(n_total_games)
    for(i in 1:n_total_games) {
      if(is.na(effective_team_goals[i]) || is.na(effective_opp_goals[i])) {
        result[i] <- 0
      } else if(effective_team_goals[i] > effective_opp_goals[i]) {
        result[i] <- 1
      } else if(effective_team_goals[i] == effective_opp_goals[i]) {
        result[i] <- 0
      } else {
        result[i] <- -1
      }
    }
    
    season_indices <- rep(1:seasons, each = gamesInSeason)
    wins_by_season <- tapply(result, season_indices, function(x) sum(x == 1, na.rm = TRUE))
    draws_by_season <- tapply(result, season_indices, function(x) sum(x == 0, na.rm = TRUE))
    losses_by_season <- tapply(result, season_indices, function(x) sum(x == -1, na.rm = TRUE))
    points_by_season <- tapply(result, season_indices, function(x) {
      sum(ifelse(x == 1, 3, ifelse(x == 0, 1, 0)), na.rm = TRUE)
    })
    gd_vec <- effective_team_goals - effective_opp_goals
    gd_vec[!is.finite(gd_vec)] <- 0
    goalDiff_by_season <- tapply(gd_vec, season_indices, sum, na.rm = TRUE)
    season_goals <- tapply(team_normal_goals, season_indices, sum, na.rm = TRUE)
    season_total_xg <- tapply(total_xg_by_game, season_indices, sum, na.rm = TRUE)
    
    list(
      gamesInSeason = gamesInSeason,
      seasons = seasons,
      shots = shots,
      xg_list = xg_list,
      overall_xg = overall_xg,
      team_normal_goals = team_normal_goals,
      team_own_goals = team_own_goals,
      team_penalty_goals = team_penalty_goals,
      total_xg_by_game = total_xg_by_game,
      team_goals_by_season = season_goals,
      season_total_xg = season_total_xg,
      schedule = schedule,
      opp_shots = opp_shots,
      opp_targetXG = opp_targetXG,
      opp_actual_shots = opp_actual_shots,
      opp_normal_goals = opp_normal_goals,
      opp_own_goals = opp_own_goals,
      effective_team_goals = effective_team_goals,
      effective_opp_goals = effective_opp_goals,
      wins_by_season = wins_by_season,
      draws_by_season = draws_by_season,
      losses_by_season = losses_by_season,
      points_by_season = points_by_season,
      goalDiff_by_season = goalDiff_by_season
    )
  })
  
  #############################
  ### Helper functions to extract Home/Away data:
  #############################
  getVenueShots <- function(sim, venue) {
    idx <- which(sim$schedule == venue)
    sim$shots[idx]
  }
  
  getVenueXG <- function(sim, venue) {
    xg_vals <- c()
    for (i in seq_along(sim$xg_list)) {
      if (!is.na(sim$schedule[i]) && sim$schedule[i] == venue) {
        xg_vals <- c(xg_vals, sim$xg_list[[i]]$xg)
      }
    }
    xg_vals
  }
  
  output$histPlotHome <- renderPlot({
    sim <- simData()
    home_shots <- getVenueShots(sim, "Home")
    breaks <- seq(min(home_shots, na.rm = TRUE) - 0.5, max(home_shots, na.rm = TRUE) + 0.5, by = 1)
    hist(home_shots, breaks = breaks,
         main = "Histogram of Shots per Game (Home)",
         xlab = "Shots per Game", col = "skyblue", border = "white")
  })
  
  output$histPlotAway <- renderPlot({
    sim <- simData()
    away_shots <- getVenueShots(sim, "Away")
    breaks <- seq(min(away_shots, na.rm = TRUE) - 0.5, max(away_shots, na.rm = TRUE) + 0.5, by = 1)
    hist(away_shots, breaks = breaks,
         main = "Histogram of Shots per Game (Away)",
         xlab = "Shots per Game", col = "skyblue", border = "white")
  })
  
  output$histXGHome <- renderPlot({
    sim <- simData()
    home_xg <- getVenueXG(sim, "Home")
    xg_vals_round <- round(home_xg, 2)
    max_break <- max(1, max(xg_vals_round, na.rm = TRUE))
    breaks <- seq(0, max_break, by = 0.01)
    h <- hist(xg_vals_round, breaks = breaks, plot = FALSE, include.lowest = TRUE)
    # For plotting with log scale, ensure all bin counts are at least 1.
    h$counts[is.na(h$counts) | h$counts <= 0] <- 1
    bin_labels <- paste0(sprintf("%.2f", h$breaks[-length(h$breaks)]), "-", 
                         sprintf("%.2f", h$breaks[-1]))
    barplot(height = h$counts, names.arg = bin_labels,
            main = "Histogram of xG per Shot (Home)",
            xlab = "xG bins", ylab = "Frequency (log scale)",
            col = "lightgreen", border = "white", log = "y")
  })
  
  output$histXGAway <- renderPlot({
    sim <- simData()
    away_xg <- getVenueXG(sim, "Away")
    xg_vals_round <- round(away_xg, 2)
    max_break <- max(1, max(xg_vals_round, na.rm = TRUE))
    breaks <- seq(0, max_break, by = 0.01)
    h <- hist(xg_vals_round, breaks = breaks, plot = FALSE, include.lowest = TRUE)
    # For plotting with log scale, force any 0 or NA count to 1.
    h$counts[is.na(h$counts) | h$counts <= 0] <- 1
    bin_labels <- paste0(sprintf("%.2f", h$breaks[-length(h$breaks)]), "-", 
                         sprintf("%.2f", h$breaks[-1]))
    barplot(height = h$counts, names.arg = bin_labels,
            main = "Histogram of xG per Shot (Away)",
            xlab = "xG bins", ylab = "Frequency (log scale)",
            col = "lightgreen", border = "white", log = "y")
  })
  
  output$histGoals <- renderPlot({
    sim <- simData()
    goals <- sim$team_normal_goals
    breaks <- seq(min(goals, na.rm = TRUE) - 0.5, max(goals, na.rm = TRUE) + 0.5, by = 1)
    hist(goals, breaks = breaks,
         main = "Histogram of Team Normal Goals per Game",
         xlab = "Normal Goals per Game", col = "orange", border = "white")
  })
  
  output$histTotalXG <- renderPlot({
    sim <- simData()
    tot_xg <- sim$total_xg_by_game
    breaks <- seq(0, max(tot_xg, na.rm = TRUE) + 0.25, by = 0.25)
    hist(tot_xg, breaks = breaks,
         main = "Histogram of Total xG per Game",
         xlab = "Total xG per Game", col = "purple", border = "white", xaxt = "n")
    axis(1, at = seq(0, max(tot_xg, na.rm = TRUE) + 0.25, by = 0.5))
  })
  
  output$histSeasonGoals <- renderPlot({
    sim <- simData()
    season_goals <- sim$team_goals_by_season
    breaks <- seq(min(season_goals, na.rm = TRUE) - 0.5, max(season_goals, na.rm = TRUE) + 0.5, by = 1)
    hist(season_goals, breaks = breaks,
         main = "Histogram of Team Normal Goals per Season",
         xlab = "Team Normal Goals per Season", col = "red", border = "white")
  })
  
  output$histWins <- renderPlot({
    sim <- simData()
    wins <- sim$wins_by_season
    breaks <- seq(min(wins, na.rm = TRUE) - 0.5, max(wins, na.rm = TRUE) + 0.5, by = 1)
    hist(wins, breaks = breaks,
         main = "Histogram of Wins per Season",
         xlab = "Wins per Season", col = "blue", border = "white")
  })
  
  output$histPoints <- renderPlot({
    sim <- simData()
    pts <- sim$points_by_season
    breaks <- seq(min(pts, na.rm = TRUE) - 0.5, max(pts, na.rm = TRUE) + 0.5, by = 1)
    hist(pts, breaks = breaks,
         main = "Histogram of Points per Season",
         xlab = "Points per Season", col = "green", border = "white")
  })
  
  output$histGoalDiff <- renderPlot({
    sim <- simData()
    gd <- sim$goalDiff_by_season
    breaks <- seq(min(gd, na.rm = TRUE) - 1, max(gd, na.rm = TRUE) + 1, by = 1)
    hist(gd, breaks = breaks,
         main = "Histogram of Goal Differential per Season",
         xlab = "Goal Differential per Season", col = "purple", border = "white")
  })
  
  # Advanced mode: Individual Category Histograms
  getCatXG <- reactive({
    sim <- simData()
    if (input$mode != "Advanced - 5 Categories") return(NULL)
    all_cat <- lapply(sim$xg_list, function(game) {
      if (!is.null(game$cat)) data.frame(xg = game$xg, cat = game$cat) else NULL
    })
    all_cat <- do.call(rbind, all_cat)
    all_cat <- all_cat[!is.na(all_cat$cat), ]
    all_cat
  })
  
  renderCatHist <- function(catIndex, fillColor) {
    catData <- getCatXG()
    if (is.null(catData)) return(NULL)
    data_cat <- catData$xg[catData$cat == catIndex]
    if (length(data_cat) == 0) return(NULL)
    med_val <- round(median(data_cat, na.rm = TRUE), 3)
    mean_val <- round(mean(data_cat, na.rm = TRUE), 3)
    df <- data.frame(xg = data_cat)
    ggplot(df, aes(x = xg)) +
      geom_histogram(binwidth = 0.01, fill = fillColor, color = "black", boundary = 0) +
      labs(title = paste("xG for", names(empiricalData)[catIndex]),
           x = "xG", y = "Frequency") +
      annotate("text", x = 0.99, y = Inf, label = paste("Median:", med_val, "\nMean:", mean_val),
               hjust = 1, vjust = 1.2, size = 4, color = "black")
  }
  
  output$histCat1 <- renderPlot({ renderCatHist(1, "lightblue") })
  output$histCat2 <- renderPlot({ renderCatHist(2, "lightgreen") })
  output$histCat3 <- renderPlot({ renderCatHist(3, "lightpink") })
  output$histCat4 <- renderPlot({ renderCatHist(4, "lightyellow") })
  output$histCat5 <- renderPlot({ renderCatHist(5, "lightcyan") })
}

shinyApp(ui = ui, server = server)
