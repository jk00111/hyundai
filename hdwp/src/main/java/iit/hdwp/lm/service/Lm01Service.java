package iit.hdwp.lm.service;

import iit.hdwp.cm.vo.CodeVO;
import iit.hdwp.lm.vo.LM01VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Lm01Service {

	public int insertLabelReq(EgovMap map) throws Exception;

	public List<LM01VO> selectLmLabelReqList(EgovMap map) throws Exception;

	public int deleteLmLabelReq(EgovMap map) throws Exception;

	public LM01VO selectLmLabelReqDetail(EgovMap map) throws Exception;

	public int insertLmLabelMst(EgovMap map) throws Exception;

	public List<LM01VO> selectLableMstList(EgovMap map) throws Exception;

	public List<LM01VO> selectLableDtlList(EgovMap map) throws Exception;

	public int lmLabelDtlsave(EgovMap map) throws Exception;

	public List<LM01VO> selectLabelCdCombo(EgovMap map) throws Exception;

	public List<LM01VO> selectLmLabelReqDtlList(EgovMap map) throws Exception;

	public List<LM01VO> selectLmLabelDtlList(EgovMap map) throws Exception;

	public int lm0101ASave(EgovMap map) throws Exception;

	public int updateLmExmntId(EgovMap map) throws Exception;

	public int reqUserIdSave(EgovMap map) throws Exception;

	public LM01VO selectLmLabelAppr(EgovMap egovMap) throws Exception;

	public List<LM01VO> selectLmLabelReqDtlListAppr(EgovMap map) throws Exception;

	public List<CodeVO> selectListPrdBigOrder(EgovMap map) throws Exception;

	public List<EgovMap> selectListKaPrdlstSe(EgovMap param) throws Exception;

	public List<EgovMap> selectListKdPrdlstSe(EgovMap param) throws Exception;

	public int updateLabelOrderLst(EgovMap map) throws Exception;

	public int lm0101RSave(EgovMap map) throws Exception;
}
