#******************argument passed******************************
n=$1
round=$2
player1=$3
player2=$4

#**********read from file and save it to array*****************
count1=1
count2=1
index1=0
index2=0
echo "**************THE FILE******************"
cat input.txt
declare -A my_array
while [ $count1 -le $n ]
do

count2=1
index2=0
while [ $count2 -le $n ]
do

my_array[$index1,$index2]=$(cat input.txt | sed -n "${count1}p"  | cut -d'|' -f $count2)
count2=$(($count2 +1))
index2=$(($index2 + 1))
done

index1=$(($index1 + 1))
count1=$(($count1 +1))

done



#******************print the array***********************
print() {
for ((i = 0; i < n; i++)); do
 for ((j = 0; j < n; j++)); do
 printf "%s" "${my_array[$i,$j]}"
 if [ $j -ne $((n - 1)) ]
 then
 printf "|"
 fi 
 done

printf "\n"
done

}


#******************MOVE 1********************
move1(){
char=$1
happen=0
while [ $happen -eq 0 ]
do
echo "please enter the index"
read user
row=$(echo $user | cut -c1)
cloumn=$(echo $user | cut -c2)
row=$((row-1))
cloumn=$((cloumn-1))
if [ "${my_array[$row,$cloumn]}" != " " ]
then
echo "please choose empty place!" 
continue
fi

happen=1
my_array[$row,$cloumn]=$char

done

}



#******************MOVE 2********************


move2(){
char=$1
happen=0
while [ $happen -eq 0 ]
do
echo "please enter the index"
read user
row=$(echo $user | cut -c1)
cloumn=$(echo $user | cut -c2)
row=$((row-1))
cloumn=$((cloumn-1))
if [ "${my_array[$row,$cloumn]}" != $char ]
then
echo "please choose your mark!" 
continue
fi

happen=1
my_array[$row,$cloumn]=" "

done
}

#******************MOVE 3********************


move3(){
echo "please enter the opration"
read user
op=$(echo $user | cut -c1)
while [ $op != r ]
do 
echo "please enter r in begining"
echo "please enter the opration"
read user
op=$(echo $user | cut -c1)
done

from=$(echo $user | cut -c2)
to=$(echo $user | cut -c3)

to=$((to-1))
from=$((from-1))
for ((i = 0; i < n; i++)); do
temp="${my_array[$to,$i]}"
my_array[$to,$i]="${my_array[$from,$i]}"
my_array[$from,$i]="$temp" 
done

}

#******************MOVE 4********************


move4(){
echo "please enter the opration"
read user
op=$(echo $user | cut -c1)

while [ $op != c ]
do 
echo "please enter c in begining"
echo "please enter the opration"
read user
op=$(echo $user | cut -c1)
done

from=$(echo $user | cut -c2)
to=$(echo $user | cut -c3)


to=$((to-1))
from=$((from-1))

for ((i = 0; i < n; i++)); do
temp="${my_array[$i,$to]}"
my_array[$i,$to]="${my_array[$i,$from]}"
my_array[$i,$from]="$temp" 
done

}

#******************MOVE 5********************

move5(){
echo "please enter the opration"
read user
op=$(echo $user | cut -c1)

while [ $op != e ]
do 
echo "please enter e in begining"
echo "please enter the opration"
read user
op=$(echo $user | cut -c1)
done


from1=$(echo $user | cut -c2)
from2=$(echo $user | cut -c3)
to1=$(echo $user | cut -c4)
to2=$(echo $user | cut -c5)


to1=$((to1-1))
from1=$((from1-1))
to2=$((to2-1))
from2=$((from2-1))
temp="${my_array[$from1,$from2]}"
my_array[$from1,$from2]="${my_array[$to1,$to2]}"
my_array[$to1,$to2]="$temp" 
}

#*****************print the menu*********************
menu(){
echo "please enter your optaion"
echo "1-move1(place an empty cell)"
echo "2-move2(remove your mark from occupied cell)"
echo "3-move3(exchange rows, use (r) before index)"
echo "4-move4(exchange colums, use (c) before index)"
echo "5-move5(exchange marks, use (e) before index)"
}

#main points for game
pointx=0
pointo=0

#*****************check point for the player**********************

checkWin(){
var="$1"
#******for rows*****

for ((i = 0; i < n; i++)); do
tempx=0
tempo=0
 for ((j = 0; j < n; j++)); do
 if [ "${my_array[$i,$j]}" == "x" ]
 then
 tempx=$((tempx+1))
 elif [ "${my_array[$i,$j]}" == "o" ]
 then
 tempo=$((tempo+1))
 fi  
 done
#***point for each row*****
 if [ $var = "x" ]
 then

 if [ $tempx -eq $n ]
 then 
  pointx=$((pointx+2))
 elif [ $tempo -eq $n ]
 then
 pointx=$((pointx-3))
 fi

 else

  if [ $tempx -eq $n ]
  then 
  pointo=$((pointo-3))
 elif [ $tempo -eq $n ]
 then
 pointo=$((pointo+2))
 fi

 fi
done

#*****for columns********
for ((i = 0; i < n; i++)); do
tempx=0
tempo=0
 for ((j = 0; j < n; j++)); do
 if [ "${my_array[$j,$i]}" == "x" ]
 then
 tempx=$((tempx+1))
 elif [ "${my_array[$j,$i]}" == "o" ]
 then
 tempo=$((tempo+1))
 fi  
 done


#*******points for each column********************
 if [ $var = "x" ]
 then

 if [ $tempx -eq $n ]
 then 
  pointx=$((pointx+2))
 elif [ $tempo -eq $n ]
 then
 pointx=$((pointx-3))
 fi
 else

  if [ $tempx -eq $n ]
  then 
  pointo=$((pointo-3))
 elif [ $tempo -eq $n ]
 then
 pointo=$((pointo+2))
 fi

 fi

done

#***************for digonal************
tempx=0
tempo=0
for ((i = 0; i < n; i++)); do
if [ "${my_array[$i,$i]}" == "x" ]
 then
 tempx=$((tempx+1))
 elif [ "${my_array[$i,$i]}" == "o" ]
 then
 tempo=$((tempo+1))
 fi  
done

#**************points for digonal****************
 if [ $var = "x" ]
 then

 if [ $tempx -eq $n ]
 then 
  pointx=$((pointx+2))
 elif [ $tempo -eq $n ]
 then
 pointx=$((pointx-3))
 fi
 else

  if [ $tempx -eq $n ]
  then 
  pointo=$((pointo-3))
 elif [ $tempo -eq $n ]
 then
 pointo=$((pointo+2))
 fi

 fi


#******************opposite digonal*******************
tempx=0
tempo=0
c=$((n-1))

for ((i = 0; i < n; i++)); do
if [ "${my_array[$i,$c]}" == "x" ]
 then
 tempx=$((tempx+1))
 elif [ "${my_array[$i,$c]}" == "o" ]
 then
 tempo=$((tempo+1))
 fi
 c=$((c-1))  
done

#***********points for opposite digonal*********************
 if [ $var = "x" ]
 then

 if [ $tempx -eq $n ]
 then 
  pointx=$((pointx+2))
 elif [ $tempo -eq $n ]
 then
 pointx=$((pointx-3))
 fi
 else

  if [ $tempx -eq $n ]
  then 
  pointo=$((pointo-3))
 elif [ $tempo -eq $n ]
 then
 pointo=$((pointo+2))
 fi

 fi

echo "$player1 (X) : $pointx , $player2 (O) : $pointo"

}


#***************Check if there place on grid to do the move(for move 1,2)***********
possible=1
checkpossible(){
var="$1"
exist=0
for ((i = 0; i < n; i++)); do
 for ((j = 0; j < n; j++)); do
 if [ "${my_array[$i,$j]}" = "$var" ]
 then
 possible=1
 exist=1
 break
 fi 
 done

done

if [ $exist -eq 0 ]
then
 possible=0
fi

}



#************************MAIN***********************

echo "****************GAME START*********************"
whichround=1
altr=2
while [ $round -ne 0 ]
do

if [ $possible -eq 1 ]
then

if [ $((altr%2)) -eq 0 ]
then
now="x"
nowplayer=$player1
else
now="o"
nowplayer=$player2

fi

fi

echo "player $nowplayer ($now) round $whichround"
menu
read choice



right=0
while [ $right -eq 0 ]
do

if [ $choice -gt 5 -o $choice -lt 1 ]
then
echo "please enter valid oparation"
menu
read choice
continue
fi

right=1
done


if [ $choice -eq 1 ]
then
checkpossible " "
if [ $possible -eq 0 ]
then
echo "you can not use move 1 now"
continue

else
move1 "$now"
fi

elif [ $choice -eq 2 ]
then
checkpossible "$now"
if [ $possible -eq 0 ]
then
echo "you can not use move 2 now"
continue

else
move2 "$now"
fi

if [ $now == "x" ]
then
pointx=$((pointx+1))
else
pointo=$((pointo+1))
fi

elif [ $choice -eq 3 ]
then
move3
if [ $now == "x" ]
then
pointx=$((pointx-1))
else
pointo=$((pointo-1))
fi

elif [ $choice -eq 4 ]
then
move4
if [ $now == "x" ]
then
pointx=$((pointx-1))
else
pointo=$((pointo-1))
fi

else 
move5
if [ $now == "x" ]
then
pointx=$((pointx-2))
else
pointo=$((pointo-2))
fi


fi

print
checkWin "$now"
altr=$((altr+1))
round=$((round-1))
whichround=$((whichround+1))
done





if [ $pointx -gt $pointo ]
then
echo "$player1 (x) win"

elif [ $pointo -gt $pointx ]
then
echo "$player2 (o) win"

else
echo "draw"

fi










