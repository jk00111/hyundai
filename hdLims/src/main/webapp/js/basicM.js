/*팝업*/
$(document).ready(function() {
 var popNum = $(".popup").length;
  for(var pi=0; pi<popNum; pi++){
    piP = pi+1;
    //console.log(piP);
    // 팝업 버튼 클릭 이벤트
    (function(piE){ 
    $('.popup-button0'+piE+'').click(function() {
        $('.popup_bg, .popup0'+piE+'').fadeIn(500);
        //AUIGrid.resize("#grid_wrap");
    });
    
    // 닫기 버튼 클릭 이벤트
    $('.popup_close').click(function() {
        $('.popup_bg, .popup').fadeOut(500);
    });
    $('.popup_bg').click(function() {
        $('.popup_bg, .popup').fadeOut(500);
    });
    popupCenter(); // 첫 팝업 띄울때 center 정렬
    $(window).resize(function() {
        popupCenter();
    }); // 브라우저 창 사이즈 조절할 때도 항상 중앙 정렬
    function popupCenter() { // 팝업 center 정렬 함수
    var width = $('.popup0'+piE+'').width();
    var height = $('.popup0'+piE+'').height(); // 펍업 너비, 높이 변수 정의
    $('.popup0'+piE+'').css({
        //'left': ($(window).width() - width) / 2 + "px",
        'top': ($(window).height() - height) / 2 + "px"
    }); // 팝업 중앙 위치 계산
    } // 팝업 center 정렬 함수 끝
})(piP);
} //반복문 끝
});