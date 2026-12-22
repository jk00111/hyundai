package iit.hdwp.sc.controller;

import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import iit.hdwp.sc.service.Sc05Service;
import iit.hdwp.sc.vo.Sc05VO;
import iit.hdwp.util.CommonUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sc05Controller {
	@Autowired
	private Sc05Service sc05Service;

	@Resource(name = "propertiesService")
	protected EgovPropertyService propertyService;

	/**
	 * ATP측정 화면 이동
	 * @return "/common/NoticeDetail"
	 * @exception Exception
	 */
    @RequestMapping("sc/sc05.hdwp")
    public String sc05(Model model, Sc05VO sc05VO) throws Exception {
    	model.addAttribute("sc05VO", sc05VO);
        return "/sc/sc0501M";
    }
	/**
	 * ATP측정 상세보기 화면 이동
	 * @return "/common/NoticeDetail"
	 * @exception Exception
	 */
    @RequestMapping("sc/sc0501I.hdwp")
    public String sc0501I(Model model, Sc05VO sc05VO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(sc05VO);
    	//조회...후 데이터 얻어오기 detail 화면단
    	if(egovMap.get("saveType") != null && "detail".equals(egovMap.get("saveType")))
    		model.addAttribute("sc05VO", sc05Service.selectSc0501IDetail(egovMap));
    	else
    		model.addAttribute("sc05VO", sc05VO);

        return "/sc/sc0501I";
    }
    /**
   	 * ATP측정 목록 상세보기 조회
   	 *
   	 * @param Sc05VO
   	 * @return List<Sc05VO>
   	 * @throws Exception
   	 * @retrun List<Sc05VO>
   	 */
   	@RequestMapping("sc/selectSc0501IDetailList.hdwp")
   	@ResponseBody
   	public List<Sc05VO> selectSc0501IDetailList(HttpServletRequest request, Sc05VO sc05VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc05VO);
   		return sc05Service.selectSc0501IDetailList(egovMap);
   	}
    /**
	 * ATP측정 목록 조회
	 *
	 * @param Sc05VO
	 * @return List<Sc05VO>
	 * @throws Exception
	 * @retrun List<Sc05VO>
	 */
	@RequestMapping("sc/selectAtpMsrList.hdwp")
	@ResponseBody
	public List<Sc05VO> selectAtpMsrList(HttpServletRequest request, Sc05VO sc05VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc05VO);
		return sc05Service.selectAtpMsrList(egovMap);
	}
	/**
	 * ATP 기준, 기준 규격 조회
	 * @param Sc05VO
	 * @throws Exception
	 * @retrun Sc05VO
	 */
	@RequestMapping("sc/selectSpecVal.hdwp")
	@ResponseBody
	public Sc05VO selectSpecVal(Sc05VO sc05VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(sc05VO);
		return sc05Service.selectSpecVal(map);
	}
	/**
	 * ATP측정 저장
	 *
	 * @param Sc05VO
	 * @return int
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping(value="sc/sc0501ISave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int sc0501ISave(HttpServletRequest request, @RequestBody Sc05VO sc05VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc05VO);
		return sc05Service.sc0501ISave(egovMap);
	}
	/**
	 * ATP측정 MSR 테이블 등록 중복여부(해당점, 등록일자, 점검자 동일한 경우)
	 *
	 * @param Sc05VO
	 * @return boolean
	 * @throws Exception
	 * @retrun boolean
	*/
	@RequestMapping("sc/sc0501ICheckSave.hdwp")
	@ResponseBody
	public boolean sc0501ICheckSave(HttpServletRequest request, Sc05VO sc05VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc05VO);
		return sc05Service.sc0501ICheckSave(egovMap);
	}
}
