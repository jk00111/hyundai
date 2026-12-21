package iit.hdLims.ar.dao;

import java.util.List;

import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.ar.vo.ArLabDeptVO;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.ar.vo.ArScrInfoVO;
import iit.hdLims.ar.vo.ArSmpVO;

import org.apache.logging.log4j.util.Strings;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ar01DAO extends EgovAbstractMapper {


	/**
	 * @Method selectArReq
	 * @Date 2016. 4. 29.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰정보 조회
	 * @return ArReqVO
	 */
	public EgovMap selectArReq(EgovMap map) throws Exception {
		return selectOne("ar01.selectArReq", map);
	}


	/**
	 * @Method selectListArReq
	 * @Date 2016. 4. 29.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰 목록 조회
	 * @return List<ArReqVO>
	 */
	public List<ArReqVO> selectListArReq(EgovMap map) throws Exception {
		return selectList("ar01.selectListArReq", map);
	}

	/**
	 * @Method selectListArLabDept
	 * @Date 2016. 4. 29.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 접수부서 조회
	 * @return List<ArLabDeptVO>
	 */
	public List<ArLabDeptVO> selectListArLabDept(EgovMap map) throws Exception {
		return selectList("ar01.selectListArLabDept", map);
	}

	/**
	 * @Method selectListScrInfo
	 * @Date 2016. 4. 29.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 품질책임자 조회
	 * @return List<ArScrInfoVO>
	 */
	public List<ArScrInfoVO> selectListScrInfo(EgovMap map) throws Exception {
		return selectList("ar01.selectListRscrInfo", map);
	}

	/**
	 * @Method selectListArSmp
	 * @Date 2016. 4. 29.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰 시료 정보 조회
	 * @return List<ArSmpVO>
	 */
	public List<ArSmpVO> selectListArSmp(EgovMap map) throws Exception {
		return selectList("ar01.selectListArSmp", map);
	}

	/**
	 * @Method selectListArItm
	 * @Date 2016. 4. 29.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰 시료 시험항목 조회
	 * @return List<ArSmpVO>
	 */
	public List<ArItmVO> selectListArItm(EgovMap map) throws Exception {
		return selectList("ar01.selectListArItm", map);
	}

	/**
	 * @Method selectItmFeeSUm
	 * @Date 2016. 4. 29.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰 수수료 총합 조회
	 * @return String
	 */
	public Integer selectItmFeeSUm(EgovMap map) throws Exception{
		return selectOne("ar01.selectReqFeeSum", map);
	}

	/**
	 * @Method selectNotLabCnt
	 * @Date 2016. 5. 9.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 시험항목 접수부서 검사(의뢰부서로 지정되지 않은 시험항목 부서의 수)
	 * 의뢰배정시 해당 건이 존재하면 프로세스 진행 X
	 * @return Integer
	 */
	public Integer selectNotLabCnt(EgovMap map) throws Exception{
		return selectOne("ar01.selectNotLabCnt", map);
	}

	/**
	 * @Method selectTotalItmCnt
	 * @Date 2016. 5. 9.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 총 시험항목 수
	 * @return Integer
	 */
	public Integer selectTotalItmCnt(EgovMap map) throws Exception{
		return selectOne("ar01.selectTotalItmCnt", map);
	}

	/**
	 * @Method saveArReq
	 * @Date 2016. 4. 29.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰저장
	 * @return String
	 */
	public String saveArReq(EgovMap egovMap) throws Exception {
		update("ar01.saveArReq", egovMap); //의뢰저장

		String reqNo = (String) egovMap.get("reqNo");

		if(Strings.isEmpty(reqNo)){
			Integer reqNoKey = (Integer) egovMap.get("reqNoKey");
			egovMap.put("reqNo", reqNoKey);
			reqNo = reqNoKey.toString();
		}

		Integer labCnt = (Integer) egovMap.get("labCnt");
		Integer smpCnt = (Integer) egovMap.get("smpCnt");

		if(labCnt != null && labCnt > 0){
			delete("ar01.deleteReqLab", egovMap); //의뢰부서 삭제
			insert("ar01.saveReqLab", egovMap); //의뢰부서 일괄저장
		}

		if(smpCnt != null && smpCnt > 0){
			update("ar01.saveReqSmp", egovMap); //의뢰_시료 일괄저장
		}

		return reqNo;
	}

	/**
	 * @Method deleteReqLab
	 * @Date 2016. 5. 9.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰부서 일괄삭제
	 * @return void
	 */
	public void deleteReqLab(EgovMap egovMap) throws Exception{
		delete("ar01.deleteReqLab", egovMap);
	}

	/**
	 * @Method saveArSmp
	 * @Date 2016. 5. 2.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 시료저장(항목도 같이 저장)
	 * @return void
	 * @throws Exception
	 */
	public void saveArSmp(EgovMap egovMap) throws Exception {

		update("ar01.saveReqSmp", egovMap); //의뢰_시료 일괄저장
		Integer itmCnt = (Integer) egovMap.get("itmCnt");
		if(itmCnt != null && itmCnt > 0){
			update("ar01.saveReqSmpItm", egovMap); //의뢰_시료_항목 일괄저장
		}
	}

	/**
	 * @Method saveArItm
	 * @Date 2016. 5. 2.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 시험항목저장
	 * @return void
	 */
	public void saveArItm(EgovMap egovMap) {
		update("ar01.saveReqSmpItm", egovMap); //의뢰_시료_항목 일괄저장
	}


	/**
	 * @Method updateReqFee
	 * @Date 2016. 5. 2.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 수수료 수정
	 * @return void
	 */
	public void updateReqFee(EgovMap egovMap) {
		update("ar01.updateReqFee", egovMap);
	}

	/**
	 * @Method deleteItm
	 * @Date 2016. 5. 2.
	 * @Writter kdy
	 * @EditHistory
	 *
	 * @Discript
	 * 시험항목 삭제
	 * @return void
	 */
	public void deleteItm(EgovMap egovMap) {
		delete("ar01.deleteItm", egovMap);
	}


	/**
	 * @Method deleteAllItm
	 * @Date 2016. 5. 2.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 시험항목 일괄삭제
	 * @return void
	 */
	public void deleteAllItm(EgovMap egovMap){
		delete("ar01.deleteAllItm", egovMap);
	}


	/**
	 * @Method deleteSmp
	 * @Date 2016. 5. 2.
	 * @Writter kdy
	 * @EditHistory
	 *
	 * @Discript
	 * 시료삭제
	 * @return void
	 */
	public void deleteSmp(EgovMap egovMap) {
		delete("ar01.deleteSmp", egovMap);
	}

	/**
	 * @Method updateReqState
	 * @Date 2016. 5. 9.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 실험진행상황 수정
	 * @return void
	 */
	public void updateReqState(EgovMap egovMap) {
		update("ar01.updateReqState", egovMap);
	}

	/**
	 * 표시사항 의뢰
	 */
	public int insertLabelReq(EgovMap map) {
		return insert("ar01.insertLabelReq", map);
	}


	/**
	 * @Method smpCopy
	 * @Date 2016. 5. 27.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 시료복사
	 * @return void
	 */
	public void smpCopy(EgovMap egovMap) {
		insert("ar01.insertSmpCopy", egovMap);
		insert("ar01.insertSmpItmCopy", egovMap);
	}


	/**
	 * @Method addSmpsItms
	 * @Date 2016. 6. 30.
	 * @EditHistory
	 *
	 * @Discript
	 * 시료에 시험항목을 추가
	 * @return void
	 */
	public void insertItms(EgovMap map) {
		insert("ar01.insertItms", map);
	}


	public void updateArReqSampleInfoSe(EgovMap map) throws Exception {
		update("ar01.updateArReqSampleInfoSe", map);
	}

}
