Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410204;
	b=VFVfsYGllcPA/aqhDmqAEib+Ct+tB8fG+e9/pdZpj9mJ4mFA1uyOn27cCdZDVRx058Wn
	 P5mugjzyh6fYJY6K2iSUYlALFpggKFhcPtj6xitf/yiUQSnM4J+Tik6GDr0P4ysofeMsy
	 YbHkJODKc7xQ1IQVwrjKbz4QlsoUS1RFOnibskzZGQDEpCvgOTc8As0F7nK6ZCygjFXKt
	 nnPscflgbxQpsTSXGNr0/SXRLNE66rMkETPqU0avhydJasgX1MxCjNGXv5Op2l3frD09N
	 lurzADCX2ePRflpv5UVDNKn7VHLuFSnRD57h8zUJvQ5kD+aqabmyTPPTWPfFQU1MXww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xQYHtMzZJGwjCtzgbrzwLiT/Wr4PdaJg1a7idy4fDk0=;
	b=SSk3r58KYUF8sQjQ81zmN66ROw512tntofqdIRXzJJIJ1AN+Jn2XbwOlHmYI4uGQY0h6
	 NAWF9LVY2HJpqKb2pUu4UZigkLxdrM6FQIf/zV46+1sGvKsjwjhqwl2URNvfjQpDihhg5
	 0q3cwAWo+gzae+OLFSiyl6U5C+UaxkiniYL5YwMXW9m+QbVKCAzJMMQp7R/2NjVeiC4H4
	 uSE32oOiZ8H+oELukdCFJRwCpfGCp6G8ZhxlMse+QeOVoKiZkKhu2uWkNUqOgFJOJFgJJ
	 bsleZqkBWpk6a9t42ueuM9Z5ab6lx1O5dz24SapJZUp8fLGYHcfEIKp37NQ8Q6OA7yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLs1eBYb;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BF0606A33D
	for <io-uring@vger.kernel.org>; Fri,  4 Dec 2026 18:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0BF0606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLs1eBYb
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso493511f8f.1
        for <io-uring@vger.kernel.org>; Fri, 04 Dec 2026 10:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410202; x=1797015002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xQYHtMzZJGwjCtzgbrzwLiT/Wr4PdaJg1a7idy4fDk0=;
        b=HLs1eBYbdrX7OOLuOdJe1YUn6/QnZ+es1rBQ0Zx/BHMOSsoEFo0+icGn6mlRlsfCTQ
         T0YXBVzWXnUURgeW1KmHeZmnve/WR/+4t/F6zqiwpZVgwcwqljubvbedhpaKN5VdQUt8
         l92t3gxVdB3F1VfDecmW071TdlGhV0Nx5M7b+KJucO091RpIgh820rP70U84tD+0nQ27
         F467Edo9M8oTyRoaqucRcxeWqKBV3/A+NO1sHpRwyv2X+2CnSSA6/AlSPi55kzyFsu+D
         My8ezqnaKYEjfDjPgzKUneEp+XsPGeQl5zVi7x6nJvCTUPRSgy/R7sP2KbW7vqESzYJH
         GD5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410202; x=1797015002;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xQYHtMzZJGwjCtzgbrzwLiT/Wr4PdaJg1a7idy4fDk0=;
        b=zQIMijyQn/nlRb4rpcyIL/nVpOMVoiVvm4jBRMLaCJRborTCfwKrAVXALHTDJmTv9n
         NWYuHQM+hTplalOl63sO6XZsu3UPKwIp0Nfd+Yjk9AfN1ZaWiURlQhsjYt5nJAWtCwTs
         qwLj6CeqOMkcN9dSfXNhSDNJywBGqPJsLfnYsBXKvtodo87QxrSklq4mTb/qdyuNteeV
         pWAzYKfX020IKL7Kr5oSH0iNAi4dFipwCpX57QNFVmENwHB8z9z8iDh9oUOdq62egpjE
         wb3O2po0zERf9Ahftd++4m7EHAzWRStysm0BkN9glXI8GkavzdEjG1enLrVEowM5Jyse
         WnnQ==
X-Forwarded-Encrypted: i=1; AL+hErHLbwBRnX+Eh9Xcv8cfEd1zdhkmeI6LFHtFC2bIaDWZFcISkOv7cpn+SgsfKu6GWtixbPiTqRILUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6Orevr31BSbQdMkDXItNO3mLIeZJUjjwQ3VLSc858V2Vj1kNZ
	ZZUHcd0HcZmyv8ONvN7dcDQQiTN6XYYQuCp4ezfWqZC2HYabdNmknhld
X-Gm-Gg: AZFdTZfGujEyqPkvdlFGaEIZ094lRk/gGA5MHyNjCPZHPupq0Z4uv8AGVgCFUdikg/N
	9YspLyj8zyujBXxH7hHC6hovT8AqORH/XwcdIwCMofRK/4KVxJXj2SlMHeEtR1s69lQG6KHwp6+
	4bwZ/48y6w7bihitsJ6qY72HaQWpZvXHCTc85a7pKpccw+DK0NkdY7Bjki+V4chCTO8UMdeo7BH
	ock7pSN5pTj9ADZanRxGbN+fEu9bwuvxbWbU/PM/5LZfbeHgTzdFTZN1nEPzX6yDsO/t4wYhyOi
	cqEpXU3qvG5mJzkHKCC5gIQRqIR/5rApNthzEqzEWZyQgnSTD84uKwDjDXGIfITyG2oMjTNQf61
	c1d8NLde1PGn4UXkf1/1SI7JuoL24VvPbn3TBaYXJF2AR8IB7RDbpUfKsvLOq67WuCVIGlW6T+L
	7d5dGvNEhAuPCg9N33Aj3q0dk2VSvL0x0bjc1vumFAfK85mV6lB9eEudbHMQ7OJWNwEXfgotZ1N
	AKGWQ7agLyeBQsoUXAtFWUbx544NVdPHaUFHn5U2H2vgvlqFIdhKgbAFRcGYVPh5pkgdHLeBKQE
	rEjemSSKtlXj32jtnn7f8S+QZ7Yyn2WAccOUV0C0jOhq8uKB/sOa5K7YeUcvz8xKeFqlrtdVwqF
	b
X-Received: by 2002:a5d:5888:0:b0:4a8:12d3:c0b2 with SMTP id ffacd0b85a97d-4d1e974e57cmr5672395f8f.23.1796410201814;
        Fri, 04 Dec 2026 10:50:01 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8e0bsm7291611f8f.38.2026.12.04.10.50.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:50:01 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	Josef Bacik <josef@toxicpanda.com>,
	Cen Zhang <cenzhang@linux.microsoft.com>,
	io-uring@vger.kernel.org
Subject: [PATCH] io_uring/cancel: arm local work wakeups only for submitter
Date: Fri,  4 Dec 2026 19:49:49 +0100
Message-ID: <20261204184949.185716-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

io_uring_try_cancel_requests() arms cq_wait_nr on every DEFER_TASKRUN
ring it visits, so that io_req_local_work_add() wakes the caller.  The
wakeup goes to submitter_task, which need not be the caller.  A
cancelling task can visit a ring whose local work belongs to another
task, and ring release and io_ring_exit_work() call in as well.

A cancelling task can also visit a ring that is still disabled, where
submitter_task is NULL.  A later ZCRX event then passes it to
wake_up_state():

  BUG: kernel NULL pointer dereference, address: 00000000000008e4
  RIP: 0010:_raw_spin_lock_irqsave+0x1b/0x50
  Call Trace:
   try_to_wake_up+0x51/0x790
   io_req_local_work_add+0xbb/0x1b0
   zcrx_send_notif+0xf9/0x120

On an enabled ring, the same arm can replace the submitter's cq_wait_nr
batch threshold and cause an early wakeup.  If the submitter is not
waiting on the ring, a later local work add can still find the count
armed and wake the submitter from an unrelated interruptible sleep.

Arm cq_wait_nr only when the caller is allowed to run the ring's local
work.  The submitter-only rearm before cancellation sleeps already uses
the same ownership check.

ZCRX could skip disabled rings, as msg_ring does, but that leaves the
wrong arm on enabled rings.  Work that ZCRX queues on a disabled ring
waits there until the ring is enabled, or until io_ring_exit_work()
drains it.

ZCRX events are the only local work a disabled ring can receive, so the
NULL pointer dereference needs commit 0719e10d826a ("io_uring/zcrx:
notify user when out of buffers").  Older kernels only see the early
wakeups.

Tested in a 2-vCPU x86-64 KVM guest with a reproducer that execs with
an io_uring request pending while ZCRX copy events target a disabled
DEFER_TASKRUN ring.  v7.4-rc5 hit the NULL pointer dereference above.
With this patch, 1000 runs completed.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the tests.

Fixes: 360cd42c4e95 ("io_uring: optimise io_req_local_work_add")
Cc: stable@vger.kernel.org
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
---
Reproducer below.  It needs liburing, virtme-ng and QEMU with KVM.  The
program carries local copies of the ZCRX uAPI it uses (event
descriptors, ZCRX_CTRL_ARM_EVENT), which older system headers lack.
Build the kernel with:

  vng --kconfig --skip-modules \
      --configitem CONFIG_IO_URING=y \
      --configitem CONFIG_INET=y \
      --configitem CONFIG_NET_RX_BUSY_POLL=y \
      --configitem CONFIG_PAGE_POOL=y \
      --configitem CONFIG_IO_URING_ZCRX=y
  make -j$(nproc) LOCALVERSION=-cancel-wake-owner bzImage

Save the two files below as /tmp/io_uring-cancel-zcrx.c and
/tmp/run-io_uring-cancel-zcrx.sh, then build and run them in a guest:

  cc -O2 -Wall -Wextra -Werror -pthread /tmp/io_uring-cancel-zcrx.c \
      -luring -o /tmp/io_uring-cancel-zcrx
  chmod +x /tmp/run-io_uring-cancel-zcrx.sh
  vng --verbose --skip-modules --run ./arch/x86/boot/bzImage \
      --user root --cpus 2 --memory 2G --rodir=/tmp \
      --append oops=panic --append panic=1 \
      --exec /tmp/run-io_uring-cancel-zcrx.sh

Without this patch the guest panics with the NULL pointer dereference
quoted above.  With it, the script prints:

  7.4.0-rc5-cancel-wake-owner+
  completed=1000

==> io_uring-cancel-zcrx.c <==

// SPDX-License-Identifier: GPL-2.0
#define _GNU_SOURCE
#include <errno.h>
#include <error.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/syscall.h>
#include <unistd.h>

#include <arpa/inet.h>
#include <liburing.h>
#include <linux/io_uring.h>

#define AREA_PAGES	16384
#define RQ_ENTRIES	16384
#define ZCRX_REG_IMPORT		1
#define ZCRX_REG_NODEV		2
#define ZCRX_EVENT_COPY		1
#define ZCRX_CTRL_EXPORT		1
#define ZCRX_CTRL_ARM_EVENT	2
#define IORING_REGISTER_ZCRX_CTRL 36

struct current_zcrx_event_desc {
	__u64 user_data;
	__u32 type_mask;
	__u32 flags;
	__u64 stats_offset;
	__u64 reserved[9];
};

struct current_zcrx_ifq_reg {
	__u32 if_idx;
	__u32 if_rxq;
	__u32 rq_entries;
	__u32 flags;
	__u64 area_ptr;
	__u64 region_ptr;
	struct io_uring_zcrx_offsets offsets;
	__u32 zcrx_id;
	__u32 rx_buf_len;
	__u64 event_desc;
	__u64 reserved[2];
};

struct current_zcrx_ctrl {
	__u32 zcrx_id;
	__u32 op;
	__u64 reserved[2];
	union {
		struct {
			__u32 zcrx_fd;
			__u32 reserved[11];
		} export;
		struct {
			__u32 event_type;
			__u32 reserved[11];
		} arm;
	};
};

static struct io_uring owner_ring;
static pthread_barrier_t ready;
static int exported_fd;
static int receiver_fd;
static int sender_fd;
static char blocked_byte;

static int register_op(int fd, unsigned int op, void *arg,
		       unsigned int nr)
{
	int ret = syscall(__NR_io_uring_register, fd, op, arg, nr);

	return ret < 0 ? -errno : ret;
}

static void tcp_pair(int *rxfd, int *txfd)
{
	struct sockaddr_in addr = {
		.sin_family = AF_INET,
		.sin_addr.s_addr = htonl(INADDR_LOOPBACK),
	};
	socklen_t addrlen = sizeof(addr);
	int listener;

	listener = socket(AF_INET, SOCK_STREAM, 0);
	if (listener < 0 || bind(listener, (void *)&addr, sizeof(addr)) < 0 ||
	    listen(listener, 1) < 0 || getsockname(listener, (void *)&addr,
						     &addrlen) < 0)
		error(1, errno, "create listener");

	*txfd = socket(AF_INET, SOCK_STREAM, 0);
	if (*txfd < 0 || connect(*txfd, (void *)&addr, sizeof(addr)) < 0)
		error(1, errno, "connect");
	*rxfd = accept(listener, NULL, NULL);
	if (*rxfd < 0)
		error(1, errno, "accept");
	close(listener);
}

static void *send_copy_events(void *arg)
{
	struct current_zcrx_ifq_reg import = {
		.if_idx = exported_fd,
		.flags = ZCRX_REG_IMPORT,
	};
	struct io_uring_params params = {
		.flags = IORING_SETUP_SINGLE_ISSUER |
			 IORING_SETUP_DEFER_TASKRUN |
			 IORING_SETUP_CQE32,
	};
	struct current_zcrx_ctrl arm = {
		.op = ZCRX_CTRL_ARM_EVENT,
		.arm.event_type = ZCRX_EVENT_COPY,
	};
	struct io_uring_cqe *cqe;
	struct io_uring_sqe *sqe;
	struct io_uring ring;
	char byte = 0;
	int ret;

	(void)arg;

	ret = io_uring_queue_init_params(8, &ring, &params);
	if (ret)
		error(1, -ret, "receiver ring setup");
	ret = register_op(ring.ring_fd, IORING_REGISTER_ZCRX_IFQ, &import, 1);
	if (ret)
		error(1, -ret, "import zcrx");

	arm.zcrx_id = import.zcrx_id;
	sqe = io_uring_get_sqe(&ring);
	io_uring_prep_rw(IORING_OP_RECV_ZC, sqe, receiver_fd, NULL, 0, 0);
	sqe->ioprio = IORING_RECV_MULTISHOT;
	sqe->zcrx_ifq_idx = import.zcrx_id;
	ret = io_uring_submit(&ring);
	if (ret != 1)
		error(1, ret < 0 ? -ret : 0, "submit recvzc");
	pthread_barrier_wait(&ready);

	for (;;) {
		if (write(sender_fd, &byte, 1) != 1)
			error(1, errno, "send");
		ret = io_uring_wait_cqe(&ring, &cqe);
		if (ret || cqe->res != 1)
			error(1, ret ? -ret : 0, "recvzc: %d", cqe->res);
		io_uring_cqe_seen(&ring, cqe);

		ret = register_op(owner_ring.ring_fd,
				  IORING_REGISTER_ZCRX_CTRL, &arm, 0);
		if (ret && ret != -EINVAL)
			error(1, -ret, "rearm copy event");
	}
	return NULL;
}

static void setup_owner(void)
{
	long page_size = sysconf(_SC_PAGESIZE);
	size_t area_size = AREA_PAGES * page_size;
	size_t ring_size = RQ_ENTRIES * sizeof(struct io_uring_zcrx_rqe) +
			   page_size;

	struct current_zcrx_event_desc event = {
		.user_data = 0x1234,
		.type_mask = 1U << ZCRX_EVENT_COPY,
	};

	struct io_uring_zcrx_area_reg area = {
		.len = area_size,
	};

	struct io_uring_region_desc region = {
		.size = ring_size,
		.flags = IORING_MEM_REGION_TYPE_USER,
	};

	struct current_zcrx_ifq_reg reg = {
		.rq_entries = RQ_ENTRIES,
		.flags = ZCRX_REG_NODEV,
		.area_ptr = (uintptr_t)&area,
		.region_ptr = (uintptr_t)&region,
		.event_desc = (uintptr_t)&event,
	};

	struct current_zcrx_ctrl export = {
		.op = ZCRX_CTRL_EXPORT,
	};

	struct io_uring_params params = {
		.flags = IORING_SETUP_R_DISABLED |
			 IORING_SETUP_SINGLE_ISSUER |
			 IORING_SETUP_DEFER_TASKRUN |
			 IORING_SETUP_CQE32,
	};
	int ret;

	area.addr = (uintptr_t)mmap(NULL, area_size, PROT_READ | PROT_WRITE,
				    MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
	region.user_addr = (uintptr_t)mmap(NULL, ring_size,
					   PROT_READ | PROT_WRITE,
					   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
	if ((void *)(uintptr_t)area.addr == MAP_FAILED ||
	    (void *)(uintptr_t)region.user_addr == MAP_FAILED)
		error(1, errno, "mmap");

	ret = io_uring_queue_init_params(8, &owner_ring, &params);
	if (ret)
		error(1, -ret, "owner ring setup");
	ret = register_op(owner_ring.ring_fd, IORING_REGISTER_ZCRX_IFQ,
			  &reg, 1);
	if (ret)
		error(1, -ret, "register nodev zcrx");
	export.zcrx_id = reg.zcrx_id;
	ret = register_op(owner_ring.ring_fd, IORING_REGISTER_ZCRX_CTRL,
			  &export, 0);
	if (ret)
		error(1, -ret, "export zcrx");
	exported_fd = export.export.zcrx_fd;
}

static void submit_blocked_read(struct io_uring *ring)
{
	struct io_uring_sqe *sqe;
	int pipefd[2];
	int ret;

	if (pipe(pipefd))
		error(1, errno, "pipe");
	sqe = io_uring_get_sqe(ring);
	io_uring_prep_read(sqe, pipefd[0], &blocked_byte, 1, 0);
	ret = io_uring_submit(ring);
	if (ret != 1)
		error(1, ret < 0 ? -ret : 0, "submit blocked read");
}

int main(void)
{
	struct io_uring cancel_ring;
	pthread_t thread;
	int ret;

	setup_owner();
	tcp_pair(&receiver_fd, &sender_fd);
	pthread_barrier_init(&ready, NULL, 2);
	ret = pthread_create(&thread, NULL, send_copy_events, NULL);
	if (ret)
		error(1, ret, "pthread_create");
	pthread_barrier_wait(&ready);

	ret = io_uring_queue_init(8, &cancel_ring, 0);
	if (ret)
		error(1, -ret, "cancel ring setup");
	submit_blocked_read(&cancel_ring);
	usleep(1000);
	execl("/bin/true", "true", NULL);
	error(1, errno, "exec true");
}

==> run-io_uring-cancel-zcrx.sh <==

#!/bin/sh
uname -r
i=0
while test "$i" -lt 1000; do
	/tmp/io_uring-cancel-zcrx || exit $?
	i=$((i + 1))
done
echo "completed=$i"

 io_uring/cancel.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/cancel.c b/io_uring/cancel.c
index 5b57d27225acd..e6be39161fbe0 100644
--- a/io_uring/cancel.c
+++ b/io_uring/cancel.c
@@ -544,7 +544,8 @@ __cold bool io_uring_try_cancel_requests(struct io_ring_ctx *ctx,
 	bool ret = false;
 
 	/* set it so io_req_local_work_add() would wake us up */
-	if (ctx->flags & IORING_SETUP_DEFER_TASKRUN) {
+	if ((ctx->flags & IORING_SETUP_DEFER_TASKRUN) &&
+	    io_allowed_defer_tw_run(ctx)) {
 		atomic_set(&ctx->cq_wait_nr, 1);
 		smp_mb();
 	}
-- 
2.53.0

