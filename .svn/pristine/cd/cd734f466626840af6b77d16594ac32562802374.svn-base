package iit.hdLims.ar.dao;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ar06DAO extends EgovAbstractMapper {

	public int itmFeeSave(EgovMap map){
		Integer saveType= 0;
			int update = update("ar06.itmFeeSave", map);
			saveType = 1;
		return saveType;
	}
}
