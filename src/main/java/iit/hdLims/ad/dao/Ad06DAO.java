package iit.hdLims.ad.dao;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.ad.vo.Ad06VO;
import iit.hdLims.ar.vo.ArReqVO;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class Ad06DAO extends EgovAbstractMapper {

    public List<ArReqVO> selectRequestListByItemCd(EgovMap map) {
        return selectList("ad06.selectRequestListByItemCd", map);
    }

    public List<EgovMap> selectListOwnTypeByUser(EgovMap map) {
        return selectList("ad06.selectListOwnTypeByUser", map);
    }

    public List<Ad06VO> selectListSmpInfoByReqNoList(EgovMap map) {
        return selectList("ad06.selectListSmpInfoByReqNoList", map);
    }

    public List<Ad06VO> selectListSmpInfoByReqNoListWhenChangeDt(EgovMap map) {
        return selectList("ad06.selectListSmpInfoByReqNoListWhenChangeDt", map);
    }
}
