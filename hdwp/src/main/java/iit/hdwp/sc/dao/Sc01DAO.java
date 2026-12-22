package iit.hdwp.sc.dao;

import java.util.List;

import iit.hdwp.sc.vo.Sc01ImgVO;
import iit.hdwp.sc.vo.Sc01VO;
import iit.hdwp.util.CommonUtil;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sc01DAO extends EgovAbstractMapper {

	public Sc01VO selectCheckListDetail(EgovMap map) throws Exception {
		return (Sc01VO) CommonUtil.mapToObject(selectOne("sc01.selectCheckListDetail", map), Sc01VO.class);
	}

	public List<Sc01VO> selectChekTyCdCombo(EgovMap map) throws Exception {
		return selectList("sc01.selectChekTyCdCombo", map);
	}

	public List<Sc01VO> babyselectChekTyCdCombo(EgovMap map) throws Exception {
		return selectList("sc01.babyselectChekTyCdCombo", map);
	}

	public List<Sc01VO> nobabyselectChekTyCdCombo(EgovMap map) throws Exception {
		return selectList("sc01.nobabyselectChekTyCdCombo", map);
	}

	public List<Sc01VO> selectCheckListItems(EgovMap map) throws Exception {
		return selectList("sc01.selectCheckListItems", map);
	}

	public List<Sc01VO> selectChekItmScoreCombo(EgovMap map) throws Exception {
		return selectList("sc01.selectChekItmScoreCombo", map);
	}

	public int insertChekLstFile(Sc01ImgVO sc01ImgVO) throws Exception {
		return insert("sc01.insertChekLstFile", sc01ImgVO);
	}

	public Sc01ImgVO selectChekLstFile(EgovMap map) throws Exception {
		Sc01ImgVO fileVO = (Sc01ImgVO) CommonUtil.mapToObject(selectOne("sc01.selectChekLstFile", map), Sc01ImgVO.class) ;
		return fileVO;
	}

	public int deleteChekLstFile(EgovMap map) throws Exception {
		return delete("sc01.deleteChekLstFile", map);
	}

	public String sc0101ICheckInsert(EgovMap map) throws Exception {
		return selectOne("sc01.sc0101ICheckInsert", map);
	}

	public int tbHschk004HInsert(EgovMap map) throws Exception {
		return insert("sc01.tbHschk004HInsert", map);
	}

	public int tbHschk009DInsert(EgovMap map) throws Exception {
		return insert("sc01.tbHschk009DInsert", map);
	}

	public List<Sc01VO> selectChekLstList(EgovMap map) throws Exception {
		return selectList("sc01.selectChekLstList", map);
	}

	public List<Sc01VO> nochdSelectChekLstList(EgovMap map) throws Exception {
		return selectList("sc01.nochdSelectChekLstList", map);
	}

	public int tbHschk008DInsert(EgovMap map) throws Exception {
		return insert("sc01.tbHschk008DInsert", map);
	}

	public List<Sc01VO> selectTbHschk004HList(EgovMap map) throws Exception {
		return selectList("sc01.selectTbHschk004HList", map);
	}

	public int insertTbHschk008DConfirm(EgovMap map) throws Exception {
		return insert("sc01.insertTbHschk008DConfirm", map);
	}

	public int tbHschk004HApprIdUpdate(EgovMap map) throws Exception {
		return update("sc01.tbHschk004HApprIdUpdate", map);
	}

	public int tbHschk009DUpdate(EgovMap map) throws Exception {
		return update("sc01.tbHschk009DUpdate", map);
	}

	public int updateTbHschk004HConfirm(EgovMap map) throws Exception {
		return update("sc01.updateTbHschk004HConfirm", map);
	}

	public List<Sc01VO> selectChekUserList(EgovMap map) throws Exception {
		return selectList("sc01.selectChekUserList", map);
	}

	public List<Sc01ImgVO> selectChekLstFileList(EgovMap map) throws Exception {
		return selectList("sc01.selectChekLstFileList", map);
	}

	public void insertTbHschk008DCompl(EgovMap map) throws Exception {
		insert("sc01.insertTbHschk008DCompl", map);
	}

	public EgovMap selectMbChekLstInfo(EgovMap map) throws Exception {
		return selectOne("sc01.selectMbChekLstInfo", map);
	}

	public int insertChekLstFile2(EgovMap map) throws Exception{
		return insert("sc01.insertChekLstFile2", map);
	}

	public int saveChekImgExplnDesc(EgovMap map) throws Exception {
		return update("sc01.saveChekImgExplnDesc", map);
	}

	public EgovMap selectTbHschkAppr(EgovMap map) throws Exception {
		return selectOne("sc01.selectTbHschkAppr", map);
	}

	public EgovMap sc0101ICheckCcnfm(EgovMap map) throws Exception {
		return selectOne("sc01.sc0101ICheckCcnfm", map);
	}

	public List<Sc01VO> selectGchekUserList(EgovMap map) throws Exception {
		return selectList("sc01.selectGchekUserList", map);
	}

	public int updateCheckListChekDt(EgovMap map) throws Exception {
		return update("sc01.updateCheckListChekDt", map);
	}

	public int deleteCheckList(EgovMap map) throws Exception {
		return delete("sc01.deleteCheckList", map);
	}

	public List<EgovMap> selectChekLstFileTotalList(EgovMap map) throws Exception {
		return selectList("sc01.selectChekLstFileTotalList", map);
	}

	public List<Sc01VO> checkListCount(EgovMap map) throws Exception {
		return selectList("sc01.checkListCount", map);
	}

	public int updateFileInfo(EgovMap map) throws Exception {
		return update("sc01.updateFileInfo", map);
	}

	public List<Sc01VO> getItemNumBychekTyCd(EgovMap map) throws Exception {
		return selectList("sc01.getItemNumBychekTyCd", map);
	}
}
