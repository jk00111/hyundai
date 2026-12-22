package iit.hdwp.sm.service.impl;

import java.util.List;

import iit.hdwp.sm.dao.Sm05DAO;
import iit.hdwp.sm.service.Sm05Service;
import iit.hdwp.sm.vo.BrandMstVO;
import iit.hdwp.sm.vo.BrandVO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sm05ServiceImpl extends EgovAbstractServiceImpl implements Sm05Service {

	@Autowired
	private Sm05DAO sm05DAO;

	@Override
	public List<BrandMstVO> selectBrandMstList(EgovMap map) throws Exception {
		return sm05DAO.selectBrandMstList(map);
	}

	@Override
	public int saveBrandMst(EgovMap map) throws Exception {
		return sm05DAO.saveBrandMst(map);
	}

	@Override
	public int saveBrandMstBrofc(EgovMap map) throws Exception {
		return sm05DAO.saveBrandMstBrofc(map);
	}

	@Override
	public int saveBrand(EgovMap map) {
		return sm05DAO.saveBrand(map);
	}

	@Override
	public List<BrandVO> selectBrandList(EgovMap egovMap) throws Exception {
		return sm05DAO.selectBrandList(egovMap);
	}

	@Override
	public List<EgovMap> selectHighRiskList(EgovMap map) throws Exception{
		return sm05DAO.selectHighRiskList(map);
	}

	@Override
	public List<EgovMap> selectedHighRiskList(EgovMap map) throws Exception{
		return sm05DAO.selectedHighRiskList(map);
	}

	@Override
	public int saveHighRisk(EgovMap map) throws Exception{
		return sm05DAO.insertHighRisk(map);
	}

	@Override
	public int delHighRisk(EgovMap map) throws Exception{
		return sm05DAO.delHighRisk(map);
	}

	@Override
	public List<EgovMap> selectHighRiskList2(EgovMap map) throws Exception{
		return sm05DAO.selectHighRiskList2(map);
	}
}
