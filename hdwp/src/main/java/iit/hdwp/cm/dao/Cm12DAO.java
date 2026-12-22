package iit.hdwp.cm.dao;

import iit.hdwp.cm.vo.Cm12VO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Cm12DAO extends EgovAbstractMapper {

	public List<Cm12VO> selectBrandList(EgovMap map) throws Exception {
		return selectList("cm12.selectBrandList", map);
	}

	public List<Cm12VO> selectBizplcList(EgovMap map) throws Exception {
		return selectList("cm12.selectBizplcList", map);
	}

	public List<Cm12VO> selectFgnList(EgovMap map) throws Exception {
		return selectList("cm12.selectFgnList", map);
	}

}
