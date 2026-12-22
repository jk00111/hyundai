package iit.hdwp.cm.dao;

import iit.hdwp.mn.vo.UserInfoVO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Cm13DAO extends EgovAbstractMapper {

	public List<UserInfoVO> selectListLabUser(EgovMap map) throws Exception {
		return selectList("cm13.selectListLabUser", map);
	}

	public List<UserInfoVO> selectListLabUser2(EgovMap map) throws Exception {
		return selectList("cm13.selectListLabUser2", map);
	}

	public List<UserInfoVO> selectListLabUserAdd(EgovMap map) throws Exception {
		return selectList("cm13.selectListLabUserAdd", map);
	}
}
