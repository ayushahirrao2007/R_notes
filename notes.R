# ---------------------- Assignment of Variables ----------------------

a <- 20              # Standard assignment
20 -> b              # Rightward assignment (also valid)
print("hello")
# ------------------------- Data Types in R ---------------------------

# Numeric: Includes both integers and floating-point numbers
numeric <- c(2, 4.55, 34.55, -3, -5.66)

# Integer: Whole numbers with 'L' suffix
integer <- 34L

# Complex: Numbers with real and imaginary parts
complex <- 4 + 3i

# Logical: Boolean values
logical <- c(TRUE, FALSE)

# Character: Text in quotes
character <- c("ayush", "a", "atuhs 86*&^")

# Type checking and conversion
intL <- 23L
class(intL)
intL <- as.numeric(intL)

# ------------------------- Operators in R ----------------------------

# Arithmetic: + - * / %% %/% ^
# Relational: < > <= >= != ==
# Logical: & && | || !
# Assignment: <- ->

# Logical operator examples
a <- 2
b <- 43

a == b && b >= a             # FALSE
a == b || b >= a             # TRUE
!(a == b)                    # TRUE

c(2, TRUE, 5.66) & c(2, FALSE, 7.33)  # Element-wise AND

# ---------------------------- if-else -------------------------------

x <- 20
if (x %% 2 == 0) {
  print("even")
} else {
  print("odd")
}

x <- as.numeric(readline("Enter a number: "))
if (x %% 2 == 0) {
  print("even")
} else {
  print("odd")
}

# ------------------------- %in% Operator -----------------------------

vector <- c("ayush", "rajendra", "ahirrao")
if ("ayush" %in% vector) {
  print("found")
} else {
  print("not found")
}

# ---------------------------- switch -------------------------------

x <- switch(3, "ayush", "bob", "casey")
print(x)

age <- "24"
y <- switch(age,
            "20" = "bob",
            "23" = "casey",
            "24" = "ram",
            "25" = "shyam")
print(y)

# ---------------------------- for loop ------------------------------

for (y in 1:20) {
  if (y == 2) next
  print(y)
}

for (x in 1:30) {
  if (x %% 2 == 0) print(x)
}

for (x in 1:10) {
  print(x * 3)
}

# --------------------------- while loop -----------------------------

x <- 1
while (x <= 5) {
  print(x)
  x <- x + 1
}

n <- 20
while (n >= 0) {
  if (n %% 2 == 0) {
    print("even")
    break
  } else {
    print("odd")
  }
}

num <- as.numeric(readline("Enter number: "))
while (num <= 10) {
  if (num %% 2 == 0) {
    cat(num, "is even\n")
  } else {
    cat(num, "is odd\n")
  }
  num <- num + 1
}

v <- c("a", "y", "u", "s", "h")
x <- 1
while (x <= 10) {
  print(v)
  x <- x + 1
}

# -------------------------- Input & Output ---------------------------

name <- readline("Enter your name: ")
age <- readline("Enter your age: ")
print(paste("Hello Mr.", name, "your age is", age))

num <- as.numeric(readline("Enter a number: "))
while (num <= 10) {
  if (num %% 2 == 0) {
    cat(num, "is even\n")
  } else {
    cat(num, "is odd\n")
  }
  num <- num + 1
}

# ---------------------------- Functions -----------------------------

fun_name <- function() {
  for (y in 1:10) {
    if (y %% 2 == 0) {
      cat(y, "even\n")
    } else {
      cat(y, "odd\n")
    }
  }
}
fun_name()

new_fun <- function(x) {
  if (x %% 2 == 0) {
    print("even")
  } else {
    print("odd")
  }
}
new_fun(99)

# ------------------------- Built-in Functions ------------------------

x <- -5
print(abs(x))
print(sqrt(55))

x <- 5.6
print(ceiling(x))
print(floor(x))

x <- c(1, 2, 3.5, 76.6)
print(trunc(x))

x <- "1,2,3,4,5,6"
print(substr(x, 1, 6))

x <- "ayush"
print(tolower(x))
print(toupper(x))

x <- c("ayush", "rajendraayu", "ayushhkf")
x[2]

y <- "^ayushh"
print(grep(y, x))

x <- c(1:10)
print(sum(x))

x <- c(1:10, 2, 88, 99, 54, 3, 2)
print(min(x))
print(max(x))

# ------------------------ Data Structures ----------------------------

# Vectors, Matrix, Array, List, Data Frames

A <- c(1, 2, 3, 4, 5)
sq <- seq(0, 100, by = 10)

char <- c("ayush"=1, "ahirrao"=2, "rishabpant"=3,
          "sunil gavaskara"=4, "tendulkar"=5)
char[5]  # Indexing by position

a1 <- c(1, 2, 3, 4, 5.6)
a2 <- c("ayush", "ahirrao", "ahirrao")
a3 <- c(a1, a2)  # Mixed data types in one vector (coerced to character)           

names(a2) <- c("y1", "y2", "y3")

# ----------------------------- Lists ---------------------------------

# Lists in R combination of vector

a1 <- c(1, 2, 3, 4, 5.6)
a2 <- c("ayush", "ahirrao", "ahirrao")
list1<-list(a1,a2)

# -------------------------- vector functions ------------------------------

#rep()
rep(c(2,3,4),time=4)
rep(c(2,3,4),each=4)

#seq()

seq(from=1, to=20, by=1)

#any & all

x<-1;10
any(x<9)
all(x>9)

# -------------------------------- Arrays ------------------------------------
#Arrays allows us to store data in more than two dimension:-
#array_name<-array(data,dim=())

a1<-c(1,2,3)
a2<-c(33,44,55,66,77)
a3<-array(c(a1,a2),dim=c(3,4,5))

# ------------------------------ Data frame ----------------------------------

teachers_data <- data.frame(
  teacher = c("casey","bob","michael"),
  subjects = c("maths","physics","geography"),
  salary = c(19000,19000,19000)
)


dim(teachers_data) #printing dimesion on frame
nrow(teachers_data) #number of rows
ncol(teachers_data) #number of colomn
summary(teachers_data)

teachers_data[1] #teachers_data[1:3]
teachers_data[["teacher"]]
teachers_data$subjects

#to create additional row
rbind(teachers_data,c("ayush","chemistry",20000))

#to create additional COLOUMN
cbind(teachers_data,education=c("m.com","bsc","ma")) 

# ------------------------- Data visualization(pie) --------------------------

#visualizaing data through pie chart

a<-c(23,55,98,45,66)

#lableing each subject by each name
labels<-c("english","physics","aiml","chemistry","hitory")

#making pie chart
pie(a,labels, main = "student marks in subjects",init.angle = 30)

#main = "student marks in subjects" is for giving title
#init.angle = 90 (optional) for starting  

#adding colurs(optional)
colours<-c("red","blue","yellow","orange","black")
pie(a,labels, main = "student marks in subjects",init.angle = 90,col = colours)

#adding (suchi) information table
legend("bottomright",labels, fill = colours)

# ------------------------- Data visualization(bar) --------------------------
#bar charts visualization

#barplot(y axis, names.argx axis)
#names.arg indicates the name

subject<-c("AMS","BEE","PIC")
marks<-c(55,55,88)
barplot(marks, names.arg=subject)

#to add colour 
barplot(marks, names.arg=subject, col = "pink")

#to add texture
barplot(marks, names.arg=subject, density = 5, main = "2nd sem marks")

#adding x lable & y lable
barplot(marks, names.arg=subject, density = 5, main = "2nd sem marks", xlab = "marks", ylab = "subjects name")

#customizinng limit of y axis
barplot(marks, names.arg=subject, density = 5, main = "2nd sem marks", xlab = "marks", ylab = "subjects name", ylim = c(1,100))        

#customizinng width
barplot(marks, names.arg=subject, density = 5, main = "2nd sem marks", xlab = "marks", ylab = "subjects name", ylim = c(1,100), width = c(--5,5,6))        

# ----------------------- Data visualization(Histogram) -----------------------

#hist(v,main, xlab, ylab, xlim, ylim, breaks, col, border)



