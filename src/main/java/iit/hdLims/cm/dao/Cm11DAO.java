package iit.hdLims.cm.dao;

import iit.hdLims.mn.vo.UserInfoVO;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Cm11DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();
	
	public List<UserInfoVO> selectListLabUser(EgovMap map) {
		return selectList("cm11.selectListLabUser", map);
	}
}
