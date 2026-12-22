package iit.hdwp.sc.dao;

import iit.hdwp.sc.vo.Sc06VO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sc06DAO extends EgovAbstractMapper {

	public List<Sc06VO> selectAtpSpecList(EgovMap map) throws Exception {
		return selectList("sc06.selectAtpSpecList", map);
	}

	public int deleteScAtpSpec(EgovMap map) throws Exception {
		return delete("sc06.deleteScAtpSpec", map);
	}

	public int insertScAtpSpec(EgovMap map) throws Exception {
		return insert("sc06.insertScAtpSpec", map);
	}

}
