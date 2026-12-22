package iit.hdwp.cm.service.impl;

import java.util.List;

import iit.hdwp.cm.dao.Cm01DAO;
import iit.hdwp.cm.service.Cm01Service;
import iit.hdwp.cm.vo.CodeVO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Cm01ServiceImpl extends EgovAbstractServiceImpl implements Cm01Service {

	@Autowired
	private Cm01DAO cm01DAO;

	@Override
	public List<CodeVO> selectUpMenuList(EgovMap map) {
		return cm01DAO.selectUpMenuList(map);
	}

	@Override
	public List<CodeVO> selectCodeComboList(EgovMap map) throws Exception {
		return cm01DAO.selectCodeComboList(map);
	}

	@Override
	public List<CodeVO> selectCodeComboPopList(EgovMap map) throws Exception {
		return cm01DAO.selectCodeComboPopList(map);
	}

	@Override
	public List<CodeVO> selectCodeComboPopList2(EgovMap map) throws Exception {
		return cm01DAO.selectCodeComboPopList2(map);
	}

	//
	@Override
	public List<CodeVO> selectCodeComboPopTk(EgovMap map) throws Exception {
		return cm01DAO.selectCodeComboPopTk(map);
	}
	@Override
	public List<CodeVO> selectCodeComboPopTk2(EgovMap map) throws Exception {
		return cm01DAO.selectCodeComboPopTk2(map);
	}
	@Override
	public List<CodeVO> selectCodeComboPopTk3(EgovMap map) throws Exception {
		return cm01DAO.selectCodeComboPopTk3(map);
	}
	//

	@Override
	public List<CodeVO> selectbrand(EgovMap map) throws Exception {
		return cm01DAO.selectbrand(map);
	}

	@Override
	public List<CodeVO> selectSysim(EgovMap map) throws Exception {
		return cm01DAO.selectSysim(map);
	}

	@Override
	public List<CodeVO> selectDept(EgovMap map) throws Exception {
		return cm01DAO.selectDept(map);
	}

	@Override
	public List<CodeVO> selectParentDept(EgovMap map) throws Exception {
		return cm01DAO.selectParentDept(map);
	}

	@Override
	public List<CodeVO> selectLabDept(EgovMap map) throws Exception {
		return cm01DAO.selectLabDept(map);
	}

	@Override
	public List<CodeVO> selectCodeList(EgovMap map) throws Exception {
		return cm01DAO.selectCodeList(map);
	}

}
