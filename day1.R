
#### part 1 - complete ####
data <- read.csv("data/day1.csv", header = F)

direction <- substr(data$V1, 0, 1)

num_val <- as.numeric(substr(data$V1, 2, 10))

start_point <- 50


(100-5) %% 99
(5 - 10) %% 99

(100-5) %% 100
(5 - 10) %% 100

num_zero <- 0

for(i in 1:nrow(data)){
  if(direction[i] == "L"){
   start_point <- (start_point - num_val[i]) %% 100
  }else{
    start_point <- (start_point + num_val[i]) %% 100
  }
  
  if(start_point == 0){
    num_zero <- num_zero + 1
  }
}

num_zero

#### part 2 - in progress ####

start_point <- 50
num_zero <- 0
num_cross_zero <- 0
num_extra_cross <- 0

(50 - 68) %% 100

## cross more than once

for(i in 1:nrow(data)){
# for(i in 1:length(data)){
#   
  if(num_val[i]/100 > 1){
    num_extra_cross <- num_extra_cross + (floor(num_val[i]/100) - 1)

    # if((direction[i] == "L") & (((start_point - num_val[i]) %% 100) == 0 )){
    #   num_extra_cross <- num_extra_cross - 1
    # }
    # if((direction[i] == "R") & (((start_point + num_val[i]) %% 100) == 0 )){
    #   num_extra_cross <- num_extra_cross - 1
    # }
  }
 
  
  if(direction[i] == "L"){
    
    
    if((start_point - num_val[i])< 0){
      num_cross_zero <- num_cross_zero + 1
    }

    start_point <- (start_point - num_val[i]) %% 100
  }else{
    if((start_point + num_val[i])> 100){
      num_cross_zero <- num_cross_zero + 1
    }
    start_point <- (start_point + num_val[i]) %% 100
  }
  
  
  
  if(start_point == 0){
    num_zero <- num_zero + 1
  }
}

num_zero + num_cross_zero + num_extra_cross 

## 3046 too low
## 5849 too high
## 6050 too high

#### part 2 test ####

data = c("L68",
"L30",
"R48",
"L5",
"R60",
"L55",
"L1",
"L99",
"R14",
"L82")

direction <- substr(data, 0, 1)

num_val <- as.numeric(substr(data, 2, 10))

50 + 1000

150/100

(50 + 150) %% 100
