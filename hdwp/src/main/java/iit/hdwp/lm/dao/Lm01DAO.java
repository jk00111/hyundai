package iit.hdwp.lm.dao;

import iit.hdwp.cm.vo.CodeVO;
import iit.hdwp.lm.vo.LM01VO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Lm01DAO extends EgovAbstractMapper {

	public int insertLabelReq(EgovMap map) throws Exception {
		return insert("lm01.insertLabelReq", map);
	}

	public List<LM01VO> selectLmLabelReqList(EgovMap map) throws Exception {
		return selectList("lm01.selectLmLabelReqList", map);
	}

	public int deleteLmLabelReq(EgovMap map) throws Exception {
		return update("lm01.deleteLmLabelReq", map);
	}

	public LM01VO selectLmLabelReqDetail(EgovMap map) throws Exception {
		LM01VO lm01VO = (LM01VO)CommonUtil.mapToObject(selectOne("lm01.selectLmLabelReqDetail", map), LM01VO.class);
		if(lm01VO == null)
			lm01VO = new LM01VO();
		return lm01VO;
	}

	public int insertLmLabelMst(EgovMap map) throws Exception {
		return insert("lm01.insertLmLabelMst", map);
	}

	public int updateLmLabelMst(EgovMap map) throws Exception {
		return update("lm01.updateLmLabelMst", map);
	}

	public int deleteLmLabelMst(EgovMap map) throws Exception {
		return update("lm01.deleteLmLabelMst", map);
	}

	public List<LM01VO> selectLableMstList(EgovMap map) throws Exception {
		return selectList("lm01.selectLableMstList", map);
	}

	public List<LM01VO> selectLableDtlList(EgovMap map) throws Exception {
		return selectList("lm01.selectLableDtlList", map);
	}

	public int insertLmLabelDtl(EgovMap map) throws Exception {
		return insert("lm01.insertLmLabelDtl", map);
	}

	public int updateLmLabelDtl(EgovMap map) throws Exception {
		return update("lm01.updateLmLabelDtl", map);
	}

	public List<LM01VO> selectLabelCdCombo(EgovMap map) throws Exception {
		return selectList("lm01.selectLabelCdCombo", map);
	}

	public List<LM01VO> selectLmLabelReqDtlList(EgovMap map) throws Exception {
		return selectList("lm01.selectLmLabelReqDtlList", map);
	}

	public List<LM01VO> selectLmLabelDtlList(EgovMap map) throws Exception {
		return selectList("lm01.selectLmLabelDtlList", map);
	}

	public int updateLmExmntId(EgovMap map) throws Exception {
		return update("lm01.updateLmExmntId", map);
	}

	public int reqUserIdSave(EgovMap map) throws Exception {
		return update("lm01.reqUserIdSave", map);
	}

	public int updateLmLabelReq(EgovMap map) throws Exception {
		return update("lm01.updateLmLabelReq", map);
	}

	public int deleteLmLabelReqDtl(EgovMap map) throws Exception {
		return delete("lm01.deleteLmLabelReqDtl", map);
	}

	public int insertLmLabelReqDtl(EgovMap map) throws Exception {
		return insert("lm01.insertLmLabelReqDtl", map);
	}

	public LM01VO selectLmLabelAppr(EgovMap map) throws Exception{
		return (LM01VO) CommonUtil.mapToObject(selectOne("lm01.selectLmLabelAppr", map),LM01VO.class);
	}
	public List<LM01VO> selectLmLabelReqDtlListAppr(EgovMap map) throws Exception {
		return selectList("lm01.selectLmLabelReqDtlListAppr", map);
	}

	public List<CodeVO> selectListKaPrdBigOrder(EgovMap map) throws Exception {
		return selectList("lm01.selectListKaPrdBigOrder", map);
	}

	public List<CodeVO> selectListKdPrdBigOrder(EgovMap map) throws Exception {
		return selectList("lm01.selectListKdPrdBigOrder", map);
	}

	public List<EgovMap> selectListKaPrdlstSe(EgovMap map) throws Exception {
		return selectList("lm01.selectListKaPrdlstSe", map);
	}

	public List<EgovMap> selectListKdPrdlstSe(EgovMap map) throws Exception {
		return selectList("lm01.selectListKdPrdlstSe", map);
	}

	public int updateLmConfirmDate(EgovMap map) throws Exception {
		return update("lm01.updateLmConfirmDate", map);
	}

	public int updateLabelOrderLst(EgovMap map) throws Exception {
		return update("lm01.updateLabelOrderLst", map);
	}

	public int updateLmLabelReqDetail(EgovMap map) throws Exception {
		return update("lm01.updateLmLabelReqDetail", map);
	}
}
