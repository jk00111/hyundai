package iit.hdwp.sm.service;

import iit.hdwp.sm.vo.BrandMstVO;
import iit.hdwp.sm.vo.BrandVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Sm05Service {
	public List<BrandMstVO> selectBrandMstList(EgovMap map) throws Exception;
	public int saveBrandMst(EgovMap map) throws Exception;
	public int saveBrandMstBrofc(EgovMap map) throws Exception;
	public int saveBrand(EgovMap egovMap) throws Exception;
	public List<BrandVO> selectBrandList(EgovMap egovMap) throws Exception;
	//고위험군
	public List<EgovMap> selectHighRiskList(EgovMap map) throws Exception;
	public List<EgovMap> selectedHighRiskList(EgovMap map) throws Exception;
	public int saveHighRisk(EgovMap map) throws Exception;
	public int delHighRisk(EgovMap map) throws Exception;

	public List<EgovMap> selectHighRiskList2(EgovMap map) throws Exception;
}
