package iit.hdLims.ad.dao;

import iit.hdLims.ad.vo.Ad01Sub02VO;
import iit.hdLims.ad.vo.Ad01VO;
import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.ar.vo.ArReqVO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ad01DAO extends EgovAbstractMapper {

	public List<Ad01VO> selectListInputSmp(EgovMap map) throws Exception {
		return selectList("ad01.selectListInputSmp", map);
	}

	public List<ArItmVO> selectListInputItmGrpAd(EgovMap egovMap) throws Exception {
		return selectList("ad01.selectListInputItmGrpAd", egovMap);
	}

	public List<Ad01VO> selectMcrnDiarDtlLst(EgovMap map) throws Exception {
		return selectList("ad01.selectMcrnDiarDtlLst", map);
	}

	public int insertMctnDiar(EgovMap map) throws Exception {
		return insert("ad01.insertMctnDiar", map);
	}

	public int updateMctnDiar1(EgovMap map) throws Exception {
		return update("ad01.updateMctnDiar1", map);
	}

	public int updateMctnDiar2(EgovMap map) throws Exception {
		return update("ad01.updateMctnDiar2", map);
	}

	public String selectMctnDiarSaveType(EgovMap map) throws Exception {
		return selectOne("ad01.selectMctnDiarSaveType", map);
	}

	public List<Ad01Sub02VO> selectAd0101PLst(EgovMap map) throws Exception {
		return selectList("ad01.selectAd0101PLst", map);
	}

	public int deleteAdMcrnDiarDtl(EgovMap map) throws Exception {
		return delete("ad01.deleteAdMcrnDiarDtl", map);
	}

	public int updateAdMcrnDiarVeriDt(EgovMap map) throws Exception {
		return update("ad01.updateAdMcrnDiarVeriDt", map);
	}

	public String checkArReqState(EgovMap map) throws Exception {
		return selectOne("ad01.checkArReqState", map);
	}

	public EgovMap selectAd0101Pdefault(EgovMap map) throws Exception {
		EgovMap vo = selectOne("ad01.selectAd0101Pdefault", map);
		if(vo == null)
			vo = new EgovMap();
		return vo;
	}

	public List<Ad01Sub02VO> selectAd0101PLst2(EgovMap map) throws Exception {
		return selectList("ad01.selectAd0101PLst2", map);
	}
	public String selectAd0101PEtc(EgovMap map) throws Exception {
		return selectOne("ad01.selectAd0101PEtc", map);
	}
}
