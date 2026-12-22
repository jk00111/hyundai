package iit.hdwp.sm.dao;

import iit.hdwp.sm.vo.Sm06VO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sm06DAO extends EgovAbstractMapper {

	public int useLogSave(EgovMap map) throws Exception {
		return insert("sm06.useLogSave", map);
	}

	public String selectUseLogMenu(EgovMap map) throws Exception {
		return selectOne("sm06.selectUseLogMenu", map);
	}

	public List<Sm06VO> selectWpUseLog(EgovMap map) throws Exception {
		return selectList("sm06.selectWpUseLog", map);
	}

}
