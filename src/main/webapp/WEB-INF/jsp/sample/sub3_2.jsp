<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<div id="subWrap">
<!-- 탭 메뉴 부분 시작 -->
                    <div id="tab" class="tab tab01 mgT10">
                        <ul>
                            <li id="tab_menu1" class="port_back tab_menu">접수</li>
                            <li id="tab_menu2" class="tab_menu">목록</li>
                        </ul>
                    </div>
                    <!-- 탭 메뉴 부분 끝 -->

                    <!-- 탭 컨텐츠 부분 시작 -->
                    <article class="tab_list">
                        <div class="tab_sub1 tab_sub">

                            <article class="subConStit">


                                <h6>의뢰 정보</h6>

                                <div class="tbBtnBox">
                                    <button class="tbBtn">접수결재요청</button>
                                </div>

                            </article>

                            <table class="tb02 mgT10 mgB20">
                                <tr>
                                    <th>기간설정</th>
                                    <td>
                                        <div class="dateBox dateBox1"><input type="text" id="datepicker1" /></div>
                                        <span class="mgL5 mgR5"> ~ </span>
                                        <div class="dateBox dateBox2"><input type="text" id="datepicker2" /></div>
                                    </td>
                                    <th>진행상황</th>
                                    <td>
                                        <select class="wd140">
<option value="">림스 접수대기</option>
<option value="">림스 접수대기01</option>
<option value="">림스 접수대기02</option>
</select>
                                    </td>
                                    <th>해당점</th>
                                    <td>
                                        <select class="wd140">
<option value="">울산점</option>
<option value="">서울점</option>
<option value="">대전점</option>
</select>
                                    </td>
                                </tr>
                                <tr>
                                    <th>선택</th>
                                    <td colspan="5">
                                        <select class="wd160">
<option value="">점검목적</option>
<option value="">점검목적01</option>
<option value="">점검목적02</option>
</select>
                                        <input type="text" class="wd450">

                                    </td>
                                </tr>

                                <tr>

                                    <th>이메일</th>
                                    <td> <input type="email" Placeholder="Email" name="" id=""></td>
                                    <th>전화번호</th>
                                    <td><input type="tel" Placeholder="Tel" name="" id=""></td>
                                    <th class="ensTh">필수필드</th>
                                    <td><input type="text" name="" id="" required></td>
                                </tr>

                                <tr>
                                    <th>힌트표기</th>
                                    <td><input type="text" name="" id="" placeholder="숫자만입력"></td>
                                    <th>읽기전용</th>
                                    <td><input type="text" name="" id="" readonly></td>
                                    <th>자동완성</th>
                                    <td><input type="text" name="" id="" autocomplete="on"></td>
                                </tr>

                            </table>

                            <article class="subConStit">
                                <h6>수강현황 목록</h6>
                                <div class="tbBtnBox">
                                    <button class="tbBtn">수검등록 내용보기</button>
                                </div>
                            </article>

                            <table class="mgT10 tb01">

                                <tr>
                                    <th>연번</th>
                                    <th>선택</th>
                                    <th>일시</th>
                                    <th>해당점</th>
                                    <th>점검목적</th>
                                    <th>소속</th>
                                    <th>점검자</th>
                                    <th>수거번호</th>
                                    <th>림스의뢰번호</th>
                                    <th>점검내용</th>
                                    <th>진행상황</th>
                                </tr>

                                <tr>
                                    <td>467</td>
                                    <td><input type="checkbox" name="c1" id="c1"><label for="c1"></label></td>
                                    <td>2016-11-11</td>
                                    <td>울산점 식품팀</td>
                                    <td>농약 잔류 검사</td>
                                    <td>식약처</td>
                                    <td>홍길동</td>
                                    <td>H-1234</td>
                                    <td>1234-1234</td>
                                    <td>산들내음 친환경 야채</td>
                                    <td>림스분석완료</td>
                                </tr>
                                <tr>
                                    <td>468</td>
                                    <td><input type="checkbox" name="c2" id="c2"><label for="c2"></label></td>
                                    <td>2016-11-11</td>
                                    <td>울산점 식품팀</td>
                                    <td>농약 잔류 검사</td>
                                    <td>식약처</td>
                                    <td>홍길동</td>
                                    <td>H-1234</td>
                                    <td>1234-1234</td>
                                    <td>산들내음 친환경 야채</td>
                                    <td>림스분석완료</td>
                                </tr>
                                <tr>
                                    <td>469</td>
                                    <td><input type="checkbox" name="c3" id="c3"><label for="c3"></label></td>
                                    <td>2016-11-11</td>
                                    <td>울산점 식품팀</td>
                                    <td>농약 잔류 검사</td>
                                    <td>식약처</td>
                                    <td>홍길동</td>
                                    <td>H-1234</td>
                                    <td>1234-1234</td>
                                    <td>산들내음 친환경 야채</td>
                                    <td>림스분석완료</td>
                                </tr>
                                <tr>
                                    <td>470</td>
                                    <td><input type="checkbox" name="c4" id="c4"><label for="c4"></label></td>
                                    <td>2016-11-11</td>
                                    <td>울산점 식품팀</td>
                                    <td>농약 잔류 검사</td>
                                    <td>식약처</td>
                                    <td>홍길동</td>
                                    <td>H-1234</td>
                                    <td>1234-1234</td>
                                    <td>산들내음 친환경 야채</td>
                                    <td>림스분석완료</td>
                                </tr>
                                <tr>
                                    <td>471</td>
                                    <td><input type="checkbox" name="c5" id="c5"><label for="c5"></label></td>
                                    <td>2016-11-11</td>
                                    <td>울산점 식품팀</td>
                                    <td>농약 잔류 검사</td>
                                    <td>식약처</td>
                                    <td>홍길동</td>
                                    <td>H-1234</td>
                                    <td>1234-1234</td>
                                    <td>산들내음 친환경 야채</td>
                                    <td>림스분석완료</td>
                                </tr>
                                <tr>
                                    <td>472</td>
                                    <td><input type="checkbox" name="c6" id="c6"><label for="c6"></label></td>
                                    <td>2016-11-11</td>
                                    <td>울산점 식품팀</td>
                                    <td>농약 잔류 검사</td>
                                    <td>식약처</td>
                                    <td>홍길동</td>
                                    <td>H-1234</td>
                                    <td>1234-1234</td>
                                    <td>산들내음 친환경 야채</td>
                                    <td>림스분석완료</td>
                                </tr>
                                <tr>
                                    <td>473</td>
                                    <td><input type="checkbox" name="c7" id="c7"><label for="c7"></label></td>
                                    <td>2016-11-11</td>
                                    <td>울산점 식품팀</td>
                                    <td>농약 잔류 검사</td>
                                    <td>식약처</td>
                                    <td>홍길동</td>
                                    <td>H-1234</td>
                                    <td>1234-1234</td>
                                    <td>산들내음 친환경 야채</td>
                                    <td>림스분석완료</td>
                                </tr>
                                <tr>
                                    <td>474</td>
                                    <td><input type="checkbox" name="c8" id="c8"><label for="c8"></label>
                                    </td>
                                    <td>2016-11-11</td>
                                    <td>울산점 식품팀</td>
                                    <td>농약 잔류 검사</td>
                                    <td>식약처</td>
                                    <td>홍길동</td>
                                    <td>H-1234</td>
                                    <td>1234-1234</td>
                                    <td>산들내음 친환경 야채</td>
                                    <td>림스분석완료</td>
                                </tr>
                                <tr>
                                    <td>475</td>
                                    <td><input type="checkbox" name="c9" id="c9"><label for="c9"></label></td>
                                    <td>2016-11-11</td>
                                    <td>울산점 식품팀</td>
                                    <td>농약 잔류 검사</td>
                                    <td>식약처</td>
                                    <td>홍길동</td>
                                    <td>H-1234</td>
                                    <td>1234-1234</td>
                                    <td>산들내음 친환경 야채</td>
                                    <td>림스분석완료</td>
                                </tr>
                                <tr>
                                    <td>476</td>
                                    <td><input type="checkbox" name="c10" id="c10"><label for="c10"></label></td>
                                    <td>2016-11-11</td>
                                    <td>울산점 식품팀</td>
                                    <td>농약 잔류 검사</td>
                                    <td>식약처</td>
                                    <td>홍길동</td>
                                    <td>H-1234</td>
                                    <td>1234-1234</td>
                                    <td>산들내음 친환경 야채</td>
                                    <td>림스분석완료</td>
                                </tr>
                            </table>

                            <article class="bbsPageBox">
                                <span>Total: 215, Page: 1/8</span>

                                <div class="bbsPageBtnBox">
                                    <span>page</span>
                                    <button class="bbsPageBtn mgL3"> < </button>
                                    <div class="bbsPageView mgL3"> 1 </div>
                                    <button class="bbsPageBtn mgL3 mgR3"> > </button>
                                    <span>of 6</span>
                                </div>

                            </article>

                        </div>
                        <div class="tab_sub2 tab_sub">내용2</div>
                    </article>
                    <!-- 탭 컨텐츠 부분 끝 -->
</div>