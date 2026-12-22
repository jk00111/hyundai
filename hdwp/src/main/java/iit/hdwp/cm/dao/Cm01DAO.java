package iit.hdwp.cm.dao;

import iit.hdwp.cm.vo.CodeVO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Cm01DAO extends EgovAbstractMapper {

	public List<CodeVO> selectUpMenuList(EgovMap map) {
		return selectList("cm01.selectUpMenuList", map);
	}

	public List<CodeVO> selectCodeComboList(EgovMap map) {
		return selectList("cm01.selectCodeComboList", map);
	}

	public List<CodeVO> selectCodeComboPopList(EgovMap map) {
		return selectList("cm01.selectCodeComboPopList", map);
	}

	public List<CodeVO> selectCodeComboPopList2(EgovMap map) {
		return selectList("cm01.selectCodeComboPopList2", map);
	}
	//
	public List<CodeVO> selectCodeComboPopTk(EgovMap map) {
		return selectList("cm01.selectCodeComboPopTk", map);
	}
	public List<CodeVO> selectCodeComboPopTk2(EgovMap map) {
		return selectList("cm01.selectCodeComboPopTk2", map);
	}
	public List<CodeVO> selectCodeComboPopTk3(EgovMap map) {
		return selectList("cm01.selectCodeComboPopTk3", map);
	}
	//
	public List<CodeVO> selectbrand(EgovMap map) {
		return selectList("cm01.selectbrand", map);
	}

	public List<CodeVO> selectSysim(EgovMap map) {
		return selectList("cm01.selectSysim", map);
	}

	public List<CodeVO> selectParentDept(EgovMap map) {
		return selectList("cm01.selectParentDept", map);
	}

	public List<CodeVO> selectDept(EgovMap map) {
		return selectList("cm01.selectDept", map);
	}

	public List<CodeVO> selectLabDept(EgovMap map) {
		return selectList("cm01.selectLabDept", map);
	}

	public List<CodeVO> selectCodeList(EgovMap map) throws Exception {
		return selectList("cm01.selectCodeList", map);
	}
}
