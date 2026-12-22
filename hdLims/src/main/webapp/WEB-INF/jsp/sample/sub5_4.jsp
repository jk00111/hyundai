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
                                <th>기간설정</th>
                                <td>
                                    <div class="dateBox dateBox1">
                                        <input type="text" id="datepicker1" />
                                    </div>
                                    <span class="mgL5 mgR5"> ~ </span>
                                    <div class="dateBox dateBox2">
                                        <input type="text" id="datepicker2" />
                                    </div>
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
                        </table>
                        <article class="subConStit">
                            <h6>작업용</h6>
                        </article>
                        <table class="tb03 mgT10 mgB20 calTb lHClose">
                            <thead>
                                <tr>
                                    <th>월</th>
                                    <th>화</th>
                                    <th>수</th>
                                    <th>목</th>
                                    <th>금</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td></td>
                                    <td></td>
                                    <td></td>
                                    <td></td>
                                    <td><span>1일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                </tr>
                                <tr>
                                    <td><span>4일</span>
                                        <div class="calDesc">Beed 증균</div>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                    <td><span>5일</span>
                                        <div class="calDesc">계대배양</div>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                    <td><span>6일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                    <td><span>7일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                    <td><span>8일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                </tr>
                                <tr>
                                    <td><span>11일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                    <td><span>12일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                    <td><span>13일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                    <td><span>14일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                    <td><span>15일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                </tr>
                                <tr>
                                    <td><span>18일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                    <td><span>19일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                    <td><span>20일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                    <td><span>21일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                    <td><span>22일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                </tr>
                                <tr>
                                    <td><span>25일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                    <td><span>26일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                    <td><span>27일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                    <td><span>28일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                    <td><span>29일</span>
                                        <div class="calNum">3-15-1</div>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        <table class="tb03 mgT10 mgB20 calTb lHClose">
                            <tr>
                                <th colspan="3">월</th>
                                <th colspan="3">화</th>
                                <th colspan="3">수</th>
                                <th colspan="3">목</th>
                                <th colspan="3">금</th>
                            </tr>
                            <tr>
                                <td colspan="3">&nbsp;</td>
                                <td colspan="3">&nbsp;</td>
                                <td colspan="3">&nbsp;</td>
                                <td colspan="3">&nbsp;</td>
                                <td>1일</td>
                                <td>&nbsp;</td>
                                <td>3-15-1</td>
                            </tr>
                            <tr>
                                <td>4일</td>
                                <td>Beed 증균</td>
                                <td>3-15-2</td>
                                <td>5일</td>
                                <td>계대배양</td>
                                <td>3-15-3</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                        </table>
</div>