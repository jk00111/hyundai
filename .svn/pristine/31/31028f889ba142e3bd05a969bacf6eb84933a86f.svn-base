package iit.hdLims.sm.dao;

import iit.hdLims.ar.vo.ArLabDeptVO;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.ar.vo.ArScrInfoVO;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.apache.logging.log4j.util.Strings;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sm13DAO extends EgovAbstractMapper {

	private static final Logger log = LogManager.getLogger();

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
		return selectOne("sm13.selectArReq", map);
	}

	public List<ArLabDeptVO> selectListArLabDept(EgovMap map) throws Exception {
		return selectList("ar01.selectListArLabDept", map);
	}

	public List<ArScrInfoVO> selectListScrInfo(EgovMap map) throws Exception {
		return selectList("ar01.selectListRscrInfo", map);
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
		return selectList("sm13.selectListArReq", map);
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
		update("sm13.saveArReq", egovMap); //의뢰저장

		String reqNo = (String) egovMap.get("reqNo");

		if(Strings.isEmpty(reqNo)){
			Integer reqNoKey = (Integer) egovMap.get("reqNoKey");
			egovMap.put("reqNo", reqNoKey);
			reqNo = reqNoKey.toString();
		}

		return reqNo;
	}

}
