function setUpButton(buttonId, label){
    let clickCount = 0

    document.getElementById(buttonId).addEventListener("click", () => {})

    clickCount++;
    console.log(`${label} 버튼 클릭 횟수: ${clickCount}`)

}


console.log(setUpButton('likeBtn', '좋아요'))