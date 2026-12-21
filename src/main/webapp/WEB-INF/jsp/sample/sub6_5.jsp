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


                        <section class="subConArea">
                            <article class="subConStit">
                                <h6>장비상세정보</h6>
                            </article>
                            <article class="tbImgTb wd20p fL mgR15">
               <img class="wd100p hei290 conLine mgB15" src="" alt="">
                                <input class="disBl wd100p" type="file" name="" id="">
                            </article>
                            <table class="tb02 mgB20 wd78p fL">
                                <tr>
                                    <th>장비관리번호</th>
                                    <td>
                                        <input type="text" name="" id="">
                                    </td>
                                    <th>장비명</th>
                                    <td>
                                        <input type="text" name="" id="">
                                    </td>
                                    <th>장비구입일자</th>
                                    <td>
                                        <input type="text" name="" id="">
                                    </td>
                                </tr>
                                <tr>
                                    <th>구분</th>
                                    <td>
                                        <input type="checkbox" name="" id="">
                                    </td>
                                    <th>교정여부</th>
                                    <td>&nbsp;</td>
                                    <th>사용여부</th>
                                    <td>&nbsp;</td>
                                </tr>
                                <tr>
                                    <th>공급업체명</th>
                                    <td>
                                        <input type="text" name="" id="">
                                    </td>
                                    <th>공급업체전화번호</th>
                                    <td>
                                        <input type="text" name="" id="">
                                    </td>
                                    <th>구입가격</th>
                                    <td>
                                        <input type="text" name="" id="">
                                    </td>
                                </tr>
                                <tr>
                                    <th>분야용도</th>
                                    <td>
                                        <input type="text" name="" id="">
                                    </td>
                                    <th>관리담당자</th>
                                    <td colspan="3">
                                        <input type="text" name="" id="">
                                    </td>
                                </tr>
                                <tr>
                                    <th>비고</th>
                                    <td colspan="6">
                                        <textarea name="" id="" cols="30" rows="3"></textarea>
                                    </td>
                                </tr>
                            </table>
                        </section>


                      <section class="subConArea">
                            <article class="subConStit fL">
                                <h6>장비상세정보</h6>
                            </article>
                            <article class="tbImgTb wd20p fL mgR15">
               <img class="wd100p hei290 conLine mgB15" src="" alt="">
                                <input class="disBl wd100p" type="file" name="" id="">
                            </article>
                            <table class="tb02 mgB20 wd78p fL">
                                <tr>
                                    <th>장비관리번호</th>
                                    <td>
                                        <input type="text" name="" id="">
                                    </td>
                                    <th>장비명</th>
                                    <td>
                                        <input type="text" name="" id="">
                                    </td>
                                    <th>장비구입일자</th>
                                    <td>
                                        <input type="text" name="" id="">
                                    </td>
                                </tr>
                                <tr>
                                    <th>구분</th>
                                    <td>
                                        <input type="checkbox" name="" id="">
                                    </td>
                                    <th>교정여부</th>
                                    <td>&nbsp;</td>
                                    <th>사용여부</th>
                                    <td>&nbsp;</td>
                                </tr>
                                <tr>
                                    <th>공급업체명</th>
                                    <td>
                                        <input type="text" name="" id="">
                                    </td>
                                    <th>공급업체전화번호</th>
                                    <td>
                                        <input type="text" name="" id="">
                                    </td>
                                    <th>구입가격</th>
                                    <td>
                                        <input type="text" name="" id="">
                                    </td>
                                </tr>
                                <tr>
                                    <th>분야용도</th>
                                    <td>
                                        <input type="text" name="" id="">
                                    </td>
                                    <th>관리담당자</th>
                                    <td colspan="3">
                                        <input type="text" name="" id="">
                                    </td>
                                </tr>
                                <tr>
                                    <th>비고</th>
                                    <td colspan="6">
                                        <textarea name="" id="" cols="30" rows="3"></textarea>
                                    </td>
                                </tr>
                            </table>
                        </section>
</div>