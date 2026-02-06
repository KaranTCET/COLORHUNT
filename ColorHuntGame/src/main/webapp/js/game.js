let score=0,timeLeft=60,timer,target,correct=0,total=0,gridSize=4;

function setLevel(l){
    if(l=="easy"){gridSize=4;timeLeft=60;}
    if(l=="medium"){gridSize=6;timeLeft=45;}
    if(l=="hard"){gridSize=8;timeLeft=30;}
    start();
}

function start(){
    generate();
    timer=setInterval(()=>{
        timeLeft--;
        document.getElementById("timer").innerHTML=timeLeft;
        if(timeLeft<=0) finish();
    },1000);
}

function generate(){
    let grid=document.getElementById("grid");
    grid.innerHTML="";
    grid.style.gridTemplateColumns=`repeat(${gridSize},70px)`;
    let colors=[];

    for(let i=0;i<gridSize*gridSize;i++)
        colors.push(rand());

    target=colors[Math.floor(Math.random()*colors.length)];
    document.getElementById("target").innerHTML=target;

    colors.forEach(c=>{
        let d=document.createElement("div");
        d.className="box";
        d.style.background=c;
        d.onclick=()=>check(c);
        grid.appendChild(d);
    });
}

function rand(){
    return '#'+Math.floor(Math.random()*16777215).toString(16);
}

function check(c){
    total++;
    if(c==target){score+=10;correct++;}
    else score-=5;
    document.getElementById("score").innerHTML=score;
    generate();
}

function finish(){
    clearInterval(timer);
    let acc=(correct/total)*100;
    location.href="ScoreServlet?score="+score+"&accuracy="+acc+"&level="+gridSize;
}
