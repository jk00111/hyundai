package iit.hdwp.sc.service;

import java.util.List;

import iit.hdwp.sc.vo.Sc01ImgVO;
import iit.hdwp.sc.vo.Sc01VO;
import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Sc01Service {

	Sc01VO selectCheckListDetail(EgovMap map) throws Exception;

	List<Sc01VO> selectChekTyCdCombo(EgovMap map) throws Exception;

	List<Sc01VO> babyselectChekTyCdCombo(EgovMap map) throws Exception;

	List<Sc01VO> nobabyselectChekTyCdCombo(EgovMap map) throws Exception;

	List<Sc01VO> selectCheckListItems(EgovMap map) throws Exception;

	List<Sc01VO> selectChekItmScoreCombo(EgovMap map) throws Exception;

	Sc01ImgVO chekLstFileUpload(Sc01ImgVO sc01ImgVO) throws Exception;

	Sc01ImgVO selectChekLstFile(EgovMap map) throws Exception;

	int deleteChekLstFile(Sc01ImgVO sc01ImgVO) throws Exception;

	boolean sc0101ICheckInsert(EgovMap map) throws Exception;

	int sc0101IInsert(EgovMap map) throws Exception;

	List<Sc01VO> selectChekLstList(EgovMap map) throws Exception;

	List<Sc01VO> nochdSelectChekLstList(EgovMap map) throws Exception;

	List<Sc01VO> selectTbHschk004HList(EgovMap map) throws Exception;

	int insertTbHschk008DConfirm(EgovMap map) throws Exception;

	int sc0101IUpdate(EgovMap map) throws Exception;

	int sc0101IApprSave(EgovMap map) throws Exception;

	List<Sc01VO> selectChekUserList(EgovMap map) throws Exception;

	List<Sc01ImgVO> selectChekLstFileList(EgovMap map) throws Exception;

	EgovMap selectMbChekLstInfo(EgovMap map) throws Exception;

	int saveChekImgExplnDesc(EgovMap map) throws Exception;

	EgovMap selectTbHschkAppr(EgovMap map) throws Exception;

	EgovMap sc0101ICheckCcnfm(EgovMap map) throws Exception;

	List<Sc01VO> selectGchekUserList(EgovMap egovMap) throws Exception;

	int deleteCheckList(EgovMap map) throws Exception;

	List<Sc01VO> checkListCount(EgovMap egovMap) throws Exception;

	int updateFileInfo(EgovMap map) throws Exception;

	List<Sc01VO> getItemNumBychekTyCd(EgovMap egovMap) throws Exception;
}
