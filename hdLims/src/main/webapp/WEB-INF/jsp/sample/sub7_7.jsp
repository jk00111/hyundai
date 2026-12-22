<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<div id="subWrap">
<article class="subConStit">
                            <h6>수검현황 조회 조건</h6>
                            <div class="tbBtnBox">
                                <button class="tbBtn">조회</button>
                                <button class="tbBtn">등록</button>
                            </div>
                        </article>
  <table class="tb02 mgT10 mgB10">
                            <tr>
                                <th class="wd10p">기간설정</th>
                                <td>
                                    <div class="dateBox dateBox1">
                                        <input type="text" id="datepicker1" />
                                    </div>
                                    <span class="mgL5 mgR5"> ~ </span>
                                    <div class="dateBox dateBox2">
                                        <input type="text" id="datepicker2" />
                                    </div>
                                </td>
                                <th class="wd10p">진행상황</th>
                                <td>
                                    <select class="wd140">
                                        <option value="">림스 접수대기</option>
                                        <option value="">림스 접수대기01</option>
                                        <option value="">림스 접수대기02</option>
                                    </select>
                                </td>
                                <th class="wd10p">해당점</th>
                                <td>
                                    <select class="wd140">
                                        <option value="">울산점</option>
                                        <option value="">서울점</option>
                                        <option value="">대전점</option>
                                    </select>
                                </td>
                            </tr>
                            <tr>
                                <th class="wd10p">선택</th>
                                <td colspan="5">
                                    <select class="wd160">
                                        <option value="">점검목적</option>
                                        <option value="">점검목적01</option>
                                        <option value="">점검목적02</option>
                                    </select>
                                    <input type="text" class="wd450">
                                </td>
                            </tr>
                        </table>

<section class="subConArea hei500">

                        <div class="conLine hT mgR15">
                            <article class="subConStit">
                                <h6>항목 목록</h6>
                                <div class="tbBtnBox">
                                    <button class="tbBtn">조회</button>
                                    <button class="tbBtn">등록</button>
                                </div>
                            </article>
                            <table class="tb03">
                                <thead>
                                    <tr>
                                        <th class="wd50">번호</th>
                                        <th>1</th>
                                        <th>2</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>1</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                    <tr>
                                        <td>2</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                    <tr>
                                        <td>3</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                    <tr>
                                        <td>4</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                    <tr>
                                        <td>5</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                    <tr>
                                        <td>6</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                    <tr>
                                        <td>7</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                    <tr>
                                        <td>8</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                    <tr>
                                        <td>9</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                    <tr>
                                        <td>10</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                    <tr>
                                        <td>11</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                    <tr>
                                        <td>12</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                    <tr>
                                        <td>12</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                    <tr>
                                        <td>12</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                    <tr>
                                        <td>12</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                          <div class="conLine conLineBoxWdR">
                            <article class="subConStit">
                                <h6>항목 목록</h6>
                                <div class="tbBtnBox">
                                    <button class="tbBtn">저장</button>
                                </div>
                            </article>
                            <table class="tb02">
                                <tr>
                                    <th class="wd12p">기간설정</th>
                                    <td class="wd39p">
                                     <div class="dateBox dateBox1">
                                        <input type="text" id="datepicker1" />
                                    </div>
                                    <span class="mgL5 mgR5"> ~ </span>
                                    <div class="dateBox dateBox2">
                                        <input type="text" id="datepicker2" />
                                    </div>
                                    </td>
                                    <th class="wd12p">진행상황</th>
                                    <td>
                                        <select class="wd80">
                                            <option value="">림스 접수대기</option>
                                            <option value="">림스 접수대기01</option>
                                            <option value="">림스 접수대기02</option>
                                        </select>
                                    </td>
                                    <th class="wd10p">해당점</th>
                                    <td>
                                        <select class="wd63">
                                            <option value="">울산점</option>
                                            <option value="">서울점</option>
                                            <option value="">대전점</option>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <th class="wd12p">선택</th>
                                    <td colspan="5">
                                        <select class="wd160">
                                            <option value="">점검목적</option>
                                            <option value="">점검목적01</option>
                                            <option value="">점검목적02</option>
                                        </select>
                                        <input type="text" class="wd350">
                                    </td>
                                </tr>
                            </table>
                        </div>
                        <div class="conLine conLineBoxWdR mgT15 psR">
                            <div class="bbsPageBtnBox2 mgT10">
                                <button class="bbsPageBtn mgR5">
                                    < </button>
                                        <span class="psR psT2 ftSz13"> 02월 12일 </span>
                                        <button class="bbsPageBtn mgL5"> > </button>
                            </div>
                            <article class="subConStit">
                                <h6>항목 목록</h6>
                                <div class="tbBtnBox">
                                    <button class="tbBtn">일괄보기</button>
                                </div>
                            </article>
                            <table class="tb02">
                                <tr>
                                    <th class="wd12p">기간설정</th>
                                    <td class="wd41p">
                                    <div class="dateBox dateBox1">
                                        <input type="text" id="datepicker1" />
                                    </div>
                                    <span class="mgL5 mgR5"> ~ </span>
                                    <div class="dateBox dateBox2">
                                        <input type="text" id="datepicker2" />
                                    </div>
                                    </td>
                                    <th class="wd12p">진행상황</th>
                                    <td>
                                        <select class="wd100">
                                            <option value="">림스접수대기</option>
                                            <option value="">림스접수대기01</option>
                                            <option value="">림스접수대기02</option>
                                        </select>
                                    </td>
                                    <th class="wd9p">해당점</th>
                                    <td>
                                        <select class="wd63">
                                            <option value="">울산점</option>
                                            <option value="">서울점</option>
                                            <option value="">대전점</option>
                                        </select>
                                    </td>
                                </tr>
                            </table>
                            <article class="subConStit">
                                <h6>항목 목록</h6>
                                <div class="tbBtnBox">
                                    <button class="tbBtn">일괄입력</button>
                                </div>
                            </article>
                            <table class="tb03 mgR15">
                                <thead>
                                    <tr>
                                        <th class="wd50">번호</th>
                                        <th>1</th>
                                        <th>2</th>
                                        <th>2</th>
                                        <th>2</th>
                                        <th>2</th>
                                        <th>2</th>
                                        <th>2</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>1</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                    <tr>
                                        <td>2</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                    <tr>
                                        <td>3</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                    <tr>
                                        <td>4</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                    <tr>
                                        <td>5</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                        <td>내용</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>


</section>
</div>