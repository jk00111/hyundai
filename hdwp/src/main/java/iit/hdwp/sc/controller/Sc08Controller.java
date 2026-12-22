package iit.hdwp.sc.controller;

import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdwp.sc.service.Sc08Service;
import iit.hdwp.sc.vo.Sc08VO;
import iit.hdwp.util.CommonUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import java.util.List;

@Controller
public class Sc08Controller {

	@Autowired
	private Sc08Service sc08Service;

    @Resource(name = "propertiesService")
   	protected EgovPropertyService propertyService;

	/**
	 * ATP측정 화면 이동
	 * @return "/common/NoticeDetail"
	 * @exception Exception
	 */
    @RequestMapping("sc/sc08.hdwp")
    public String sc08(Model model, Sc08VO sc08VO) throws Exception {
    	model.addAttribute("sc08VO", sc08VO);
        return "/sc/sc0801M";
    }
	/**
	 * ATP측정 상세보기 화면 이동
	 * @return "/common/NoticeDetail"
	 * @exception Exception
	 */
    @RequestMapping("sc/sc0801I.hdwp")
    public String sc0801I(Model model, Sc08VO sc08VO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(sc08VO);
    	//조회...후 데이터 얻어오기 detail 화면단
    	if(egovMap.get("saveType") != null && "detail".equals(egovMap.get("saveType")))
    		model.addAttribute("sc08VO", sc08Service.selectSc0801IDetail(egovMap));
    	else
    		model.addAttribute("sc08VO", sc08VO);

        return "/sc/sc0801I";
    }
    
    /**
      	 * ATP측정 목록 상세보기 조회
      	 *
      	 *
      	 * @return List<Sc08VO>
      	 * @throws Exception
      	 * @retrun List<Sc08VO>
      	 */
      	@RequestMapping("sc/selectSc0801IDetailList.hdwp")
      	@ResponseBody
      	public List<Sc08VO> selectSc0801IDetailList(HttpServletRequest request, Sc08VO sc08VO) throws Exception {
      		EgovMap egovMap = CommonUtil.voToEgovMap(sc08VO);
      		return sc08Service.selectSc0801IDetailList(egovMap);
      	}
       /**
   	 * ATP측정 목록 조회
   	 *
   	 *
   	 * @return List<Sc08VO>
   	 * @throws Exception
   	 * @retrun List<Sc08VO>
   	 */
   	@RequestMapping("sc/selectPpmMsrList.hdwp")
   	@ResponseBody
   	public List<Sc08VO> selectPpmMsrList(HttpServletRequest request, Sc08VO sc08VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc08VO);
   		return sc08Service.selectPpmMsrList(egovMap);
   	}

   	/**
   	 * ATP측정 저장
   	 *
   	 *
   	 * @return int
   	 * @throws Exception
   	 * @retrun int
   	 */
   	@RequestMapping(value="sc/sc0801ISave.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public int sc0801ISave(HttpServletRequest request, @RequestBody Sc08VO sc08VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc08VO);
   		return sc08Service.sc0801ISave(egovMap);
   	}
   	/**
   	 * ATP측정 MSR 테이블 등록 중복여부(해당점, 등록일자, 점검자 동일한 경우)
   	 *
   	 * @return boolean
   	 * @throws Exception
   	 * @retrun boolean
   	*/
   	@RequestMapping("sc/sc0801ICheckSave.hdwp")
   	@ResponseBody
   	public boolean sc0801ICheckSave(HttpServletRequest request, Sc08VO sc08VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc08VO);
   		return sc08Service.sc0801ICheckSave(egovMap);
   	}
}
